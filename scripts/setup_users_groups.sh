#!/usr/bin/env bash
# Provision five sample employee accounts and software-team groups for TechNova Solutions.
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

# Team group -> sample employee login name.
declare -A TEAM_USERS=(
  [frontend]="sara"
  [backend]="ahmed"
  [ai]="nour"
  [devops]="omar"
  [design]="mariam"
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
for team in "${!TEAM_USERS[@]}"; do
  ensure_group "$team"
done

for team in "${!TEAM_USERS[@]}"; do
  username="${TEAM_USERS[$team]}"
  if id "$username" >/dev/null 2>&1; then
    log "User already exists: ${username}"
  else
    # Create a home directory and Bash login shell; use employees as the primary group.
    # useradd does not set a password, so set one separately with passwd when needed.
    useradd --create-home --shell /bin/bash --gid "$COMMON_GROUP" "$username"
    log "Created user: ${username}"
  fi
  # -a preserves existing supplementary groups; -G adds the software-team group.
  usermod --append --groups "$team" "$username"
  log "Assigned ${username} to ${team}"
done

for team in "${!TEAM_USERS[@]}"; do
  directory="${COMPANY_ROOT}/${team}"
  install -d -o root -g "$team" -m 2770 "$directory"
  log "Prepared ${directory} (owner root:${team}, mode 2770)"
done

printf '\nProvisioning summary (id output):\n'
for username in "${TEAM_USERS[@]}"; do
  id "$username"
done

cat <<'NOTICE'

Next steps:
  1. Set individual passwords interactively, for example: sudo passwd sara
  2. Test access by switching users; do not put passwords in this script.
  3. Review docs/IMPLEMENTATION_EN.md for command and permissions notes.
NOTICE
