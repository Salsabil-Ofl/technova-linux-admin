# TechNova Solutions — Linux Users, Groups, and Permissions

An educational Ubuntu project that provisions five sample employee accounts, five software-team groups, and team directories with controlled Linux permissions. It includes a Bash automation script, an English command walkthrough, and practical tests.

> Review the script before running it. Run it manually on a disposable Ubuntu VM or training machine with `sudo`. It does not set passwords or run automatically. Do not use it in production without reviewing the account and access policies.

## Sample users and groups

| Sample employee / login | Team group | Directory |
|---|---|---|
| Ahmed — `ahmed` | `backend` | `/srv/technova/backend` |
| Sara — `sara` | `frontend` | `/srv/technova/frontend` |
| Nour — `nour` | `ai` | `/srv/technova/ai` |
| Omar — `omar` | `devops` | `/srv/technova/devops` |
| Mariam — `mariam` | `design` | `/srv/technova/design` |

Each account has `employees` as its primary group and its team as a supplementary group. The names are fictional training examples, not actual employee identities.

## Project files

- `scripts/setup_users_groups.sh` — creates groups and accounts, adds team memberships, and prepares shared team directories.
- `docs/IMPLEMENTATION_EN.md` — explains the commands, permissions, code comments, implementation, and stricter alternatives.
- `docs/TESTING_EN.md` — practical validation and permission-testing checklist.
- `networking/` — separate Cisco Packet Tracer networking project and guide.

## Run on Ubuntu

```bash
git clone https://github.com/Salsabil-Ofl/technova-linux-admin.git
cd technova-linux-admin
bash -n scripts/setup_users_groups.sh
sudo ./scripts/setup_users_groups.sh
```

The default directory root is `/srv/technova`. To use another location:

```bash
sudo COMPANY_ROOT=/opt/technova ./scripts/setup_users_groups.sh
```

Set passwords interactively according to the lab policy, for example `sudo passwd sara`. Never commit passwords or other secrets.

## Verify

```bash
getent group employees frontend backend ai devops design
id sara
id ahmed
id nour
id omar
id mariam
stat -c '%A %a %U:%G %n' /srv/technova/*
```

## Scope note

This repository implements user/group administration and permissions, plus a separate networking project. The attached course brief also asks for file operations, searching, backups, system monitoring, and screenshots. Those additional items are not represented as completed here.
