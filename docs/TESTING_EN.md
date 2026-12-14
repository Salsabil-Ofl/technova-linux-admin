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
getent group employees it hr finance marketing
id technova_it01
id technova_it02
id technova_hr01
id technova_finance01
id technova_marketing01
```

Pass condition: all five accounts exist; each is a member of `employees` and its correct department group.

## 3. Verify department directories

```bash
stat -c '%A %a %U:%G %n' /srv/technova/*
```

Pass condition: each directory is owned by `root:<department>`, has mode `2770`, and shows the setgid indicator (`s`) in the group permission bits.

## 4. Test allowed and denied access

Set interactive passwords for the accounts used in the lab, then switch to an IT user:

```bash
sudo passwd technova_it01
sudo passwd technova_hr01
sudo -iu technova_it01
```

As `technova_it01`, create a file in IT:

```bash
touch /srv/technova/it/it-test.txt
ls -l /srv/technova/it/it-test.txt
```

Pass condition: an IT member can create the file; setgid normally makes its group `it`.

Try to list the HR directory as the IT user:

```bash
ls /srv/technova/hr
```

Pass condition: access is denied. Exit and test as the HR user:

```bash
exit
sudo -iu technova_hr01
touch /srv/technova/hr/hr-test.txt
```

Pass condition: the HR member can create a file in the HR directory. Remove only the known test files after checking, using an account that owns them or `sudo rm` with the exact test-file paths. Avoid broad deletion commands.

## 5. Check repeat-run behavior

Run the setup script again. Pass condition: it does not fail due to duplicate groups or users; memberships are retained/added and directory ownership, group, and mode are set to the documented values.

## Suggested screenshots for the course submission

1. `id` output for a user in each department.
2. `getent group` output for the five groups.
3. `stat` output showing `2770` and directory ownership.
4. Successful write access in a user's own department and denied access to a different department.
5. A second successful run demonstrating repeatable setup behavior.
