#!/usr/bin/env bash
# Provision five training accounts and department groups for TechNova Solutions.
# Run on Ubuntu as root: sudo ./scripts/setup_users_groups.sh
set -Eeuo pipefail

readonly COMPANY_ROOT="${COMPANY_ROOT:-/srv/technova}"
readonly COMMON_GROUP="employees"

log() { printf '[INFO] %s\n' "$*"; }
die() { printf '[ERROR] %s\n' "$*" >&2; exit 1; }

[[ "${EUID}" -eq 0 ]] || die "Run this script with sudo or as root."
command -v useradd >/dev/null || die "useradd is required."
command -v groupadd >/dev/null || die "groupadd is required."
command -v usermod >/dev/null || die "usermod is required."

# Department group -> employee login names. These are training placeholders.
declare -A DEPARTMENT_USERS=(
  [it]="technova_it01 technova_it02"
  [hr]="technova_hr01"
  [finance]="technova_finance01"
  [marketing]="technova_marketing01"
)

ensure_group() {
  local group_name="$1"
  if getent group "$group_name" >/dev/null; then
    log "Group already exists: ${group_name}"
  else
    groupadd "$group_name"
    log "Created group: ${group_name}"
  fi
}

ensure_group "$COMMON_GROUP"
for department in "${!DEPARTMENT_USERS[@]}"; do
  ensure_group "$department"
done

for department in "${!DEPARTMENT_USERS[@]}"; do
  read -r -a users <<< "${DEPARTMENT_USERS[$department]}"
  for username in "${users[@]}"; do
    if id "$username" >/dev/null 2>&1; then
      log "User already exists: ${username}"
    else
      # Create a home directory and Bash login shell; use employees as the primary group.
      # useradd does not set a password, so set one separately with passwd when needed.
      useradd --create-home --shell /bin/bash --gid "$COMMON_GROUP" "$username"
      log "Created user: ${username}"
    fi
    # -a preserves any existing supplementary groups; -G adds department access.
    usermod --append --groups "$department" "$username"
    log "Assigned ${username} to ${department}"
  done
done

for department in "${!DEPARTMENT_USERS[@]}"; do
  directory="${COMPANY_ROOT}/${department}"
  install -d -o root -g "$department" -m 2770 "$directory"
  log "Prepared ${directory} (owner root:${department}, mode 2770)"
done

printf '\nProvisioning summary (id output):\n'
for department in "${!DEPARTMENT_USERS[@]}"; do
  read -r -a users <<< "${DEPARTMENT_USERS[$department]}"
  for username in "${users[@]}"; do
    id "$username"
  done
done

cat <<'NOTICE'

Next steps:
  1. Set individual passwords interactively, for example: sudo passwd technova_it01
  2. Test access by switching users; do not put passwords in this script.
  3. Review the security notes in docs/IMPLEMENTATION_AR.md.
NOTICE
