# Practical Testing Checklist

> Run these steps on a disposable Ubuntu VM or training machine. Capture genuine screenshots from your own execution for the course submission.

## 1. Check syntax before execution

```bash
bash -n scripts/setup_users_groups.sh
```

Pass condition: no syntax errors and exit status `0`.

## 2. Run the script and verify users/groups

```bash
sudo ./scripts/setup_users_groups.sh
getent group employees frontend backend ai devops design
id sara
id ahmed
id nour
id omar
id mariam
```

Pass condition: all five accounts exist; each is a member of `employees` and its correct team group:

- `sara` → `frontend`
- `ahmed` → `backend`
- `nour` → `ai`
- `omar` → `devops`
- `mariam` → `design`

## 3. Verify team directories

```bash
stat -c '%A %a %U:%G %n' /srv/technova/*
```

Pass condition: each directory is owned by `root:<team>`, has mode `2770`, and shows the setgid indicator (`s`) in the group permission bits.

## 4. Test allowed and denied access

Set interactive passwords for the accounts used in the lab, then switch to Sara:

```bash
sudo passwd sara
sudo passwd ahmed
sudo -iu sara
```

As `sara`, create a file in the frontend workspace:

```bash
touch /srv/technova/frontend/frontend-test.txt
ls -l /srv/technova/frontend/frontend-test.txt
```

Pass condition: a frontend member can create the file; setgid normally makes its group `frontend`.

Try to list the backend directory as Sara:

```bash
ls /srv/technova/backend
```

Pass condition: access is denied. Exit and test as Ahmed:

```bash
exit
sudo -iu ahmed
touch /srv/technova/backend/backend-test.txt
```

Pass condition: the backend member can create a file in the backend directory. Remove only the known test files after checking, using an account that owns them or `sudo rm` with exact test-file paths. Avoid broad deletion commands.

## 5. Check repeat-run behavior

Run the setup script again. Pass condition: it does not fail due to duplicate groups or users; memberships are retained/added and directory ownership, group, and mode are set to the documented values.

## Suggested screenshots for the course submission

1. `id` output for all five users.
2. `getent group` output for the common group and five team groups.
3. `stat` output showing `2770` and directory ownership.
4. Successful write access in a user's own team and denied access to a different team.
5. A second successful run demonstrating repeatable setup behavior.
