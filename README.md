# TechNova Solutions — Linux User, Group, and Permissions Setup

An educational Ubuntu project that provisions **five sample employee accounts**, four department groups, and department directories with controlled Linux permissions. It includes a Bash automation script, an English command walkthrough, and practical tests.

> Review the script before running it. Run it manually on a disposable Ubuntu VM or training machine with `sudo`. It does not set passwords or run automatically. Do not use it in production without reviewing the account and access policies.

## Sample accounts

| Department | Group | Sample accounts |
|---|---|---|
| Information Technology | `it` | `technova_it01`, `technova_it02` |
| Human Resources | `hr` | `technova_hr01` |
| Finance | `finance` | `technova_finance01` |
| Marketing | `marketing` | `technova_marketing01` |

Each account has `employees` as its primary group and its department as a supplementary group. These are training placeholders, not real employee names.

## Project files

- `scripts/setup_users_groups.sh` — creates groups and accounts, adds department memberships, and prepares shared department directories.
- `docs/IMPLEMENTATION_EN.md` — explains the commands, permissions, code comments, implementation, and stricter alternatives.
- `docs/TESTING_EN.md` — practical validation and permission-testing checklist.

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

Set passwords interactively according to the lab policy, for example `sudo passwd technova_it01`. Never commit passwords or other secrets.

## Verify

```bash
getent group employees it hr finance marketing
id technova_it01
id technova_it02
id technova_hr01
id technova_finance01
id technova_marketing01
stat -c '%A %a %U:%G %n' /srv/technova/*
```

## Networking project

The Cisco Packet Tracer project and its separate networking guide are in [`networking/`](networking/NETWORKING.md). The supplied `cisco1.pkt` file is included unchanged; inspect its actual topology in Packet Tracer before documenting device or addressing details.

## Scope note

This repository implements the requested user/group administration and permissions portion. The attached course brief also asks for file operations, searching, backups, system monitoring, and screenshots. Those additional parts are not represented as completed by this repository.
