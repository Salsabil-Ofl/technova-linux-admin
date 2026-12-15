# Implementation and Permissions Guide — TechNova Solutions

## Purpose and sample identities

The Bash script provisions five fictional sample accounts and five software-team groups, then creates one shared directory per team under `/srv/technova`.

| Login | Sample name | Supplementary group | Shared directory |
|---|---|---|---|
| `ahmed` | Ahmed | `backend` | `/srv/technova/backend` |
| `sara` | Sara | `frontend` | `/srv/technova/frontend` |
| `nour` | Nour | `ai` | `/srv/technova/ai` |
| `omar` | Omar | `devops` | `/srv/technova/devops` |
| `mariam` | Mariam | `design` | `/srv/technova/design` |

Every account uses `employees` as its primary group and its assigned team as a supplementary group. These are fictional training examples. The script does not set passwords, grant sudo access, or modify unrelated system files.

## Commands used

| Command | Purpose | Example / notes |
|---|---|---|
| `groupadd` | Create the common and team groups if they do not exist. | `groupadd backend` |
| `useradd` | Create an account with a home directory, Bash shell, and primary group. | `useradd --create-home --shell /bin/bash --gid employees ahmed` |
| `usermod` | Add an account to its team group without removing existing supplementary memberships. | `usermod --append --groups backend ahmed`; `--append` (`-a`) matters with `--groups` (`-G`). |
| `id` | Verify a user's UID, primary group, and supplementary groups. | `id ahmed` |
| `getent group` | Check whether a group exists before attempting to create it. | `getent group backend` |
| `install -d` | Create a directory and set its owner, group, and mode in one command. | `install -d -o root -g backend -m 2770 /srv/technova/backend` |
| `chmod` | Set file or directory permissions; the script passes a numeric mode through `install -m`. | `chmod 2770 /srv/technova/backend` |
| `chown` / `chgrp` | Change ownership or group explicitly when needed. | `chown root:backend /srv/technova/backend` |

## Why is there a comment next to `useradd`?

In a Bash script, `#` starts a **comment**. Bash ignores the comment; it is explanatory text for people reading the script. Immediately above `useradd`, the comment says that the command creates the user's home directory, selects Bash as the login shell, and assigns `employees` as the primary group. It also warns that `useradd` does **not** set a password. The `useradd` command on the next line is executable; the comment is not.

Comments do not change the program's behavior. They document purpose, assumptions, or cautions.

## Understanding permission mode `2770`

`2770` consists of the setgid bit (`2`), owner permissions (`7`), group permissions (`7`), and other-user permissions (`0`).

- Owner `root`: read, write, and enter/search the directory.
- Team group: read, write, and enter/search the directory.
- Other users: no permissions.
- The setgid bit on a directory generally causes new entries to inherit the directory's team group. It does not guarantee every new file will be group-writable; the creating program and `umask` also affect file modes. Test actual behavior, and configure a suitable `umask` or ACL if policy requires it.

Each directory is owned by `root:<team>` so team members cannot rename or delete the team directory itself. Members can manage its contents according to the directory permissions.

## Comparison with stricter permission choices

| Mode | Team-group access | Other users | Suitable for | Trade-off |
|---|---|---|---|---|
| `2770` (used here) | Read, write, and enter/search | None | Collaborative team workspace | Any team member can create and modify content; broader than least privilege. |
| `2750` | Read and enter/search, no write | None | Reference material maintained only by an administrator | Members cannot create or edit content; an authorized owner must maintain it. |
| `2700` with carefully selected ownership or a separate authorized group | Ordinary team members receive no access unless explicitly granted | None | Highly confidential data or an administrator-only area | Can lock out the entire team; owner and group must be configured deliberately. |

To make a team directory read-only for its group:

```bash
sudo chmod 2750 /srv/technova/backend
```

This removes write permission from **every** member of `backend`; it does not distinguish one employee from another. For person-specific access, use a narrowly scoped group such as `backend-approvers` or carefully managed ACL entries (`setfacl` / `getfacl`) rather than claiming basic `chmod` provides per-user authorization.

Do not apply `chmod 2700` blindly to a team directory owned by `root:backend`: that mode grants permissions only to the owner and prevents the backend group from entering. Ownership and permissions must be designed together.

## How the automation works

1. `set -Eeuo pipefail` stops execution on errors, unset variables, and failed pipeline components.
2. The script checks for root privileges and the required account-management commands.
3. It creates `employees` and the five team groups only if they are missing.
4. It creates each sample user only if the account does not already exist.
5. It uses `usermod --append --groups` to add team membership without replacing existing supplementary groups.
6. It creates each team directory with owner `root`, the matching team group, and mode `2770`.
7. It runs `id` for each sample account so group membership can be inspected.
8. It prints instructions to set passwords interactively; it never stores a default password.

The script is designed for repeat runs: existing groups and accounts are not recreated. Each run does reassert the configured owner, group, and mode on team directories. Review that behavior before using it where another policy manages those directories.

## Run and verify

Run these commands on a disposable Ubuntu VM or training machine after reviewing the script:

```bash
bash -n scripts/setup_users_groups.sh
sudo ./scripts/setup_users_groups.sh
```

Verify groups, memberships, and directory modes:

```bash
getent group employees frontend backend ai devops design
id sara
id ahmed
id nour
id omar
id mariam
stat -c '%A %a %U:%G %n' /srv/technova/*
```

Expected directory mode is `2770` (often displayed as `drwxrws---`), with owner `root` and the matching team group. Set passwords interactively according to lab policy, for example:

```bash
sudo passwd sara
```

Do not rely only on a root session for access tests. Test with a member of one team and a user from another team. See `TESTING_EN.md`.

## Security and course-deliverable notes

- The sample accounts have no password configured by this script. Creating an account does not prove interactive login is ready.
- Administrative privileges are needed because account databases and `/srv/technova` are changed.
- No sudo access or real employee data is added. Do not publish real employee names or sensitive `id` output in a public repository.
- Perform practical tests in a VM or dedicated Ubuntu training environment and capture genuine screenshots after execution; no fabricated screenshots are included.
- The repository also contains a separate Packet Tracer networking project. File operations, `find`/`grep`, backups, system monitoring, and screenshots from the course brief are separate requirements and are not claimed as completed here.
