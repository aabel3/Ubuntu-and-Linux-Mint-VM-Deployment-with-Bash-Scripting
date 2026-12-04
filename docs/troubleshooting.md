# Troubleshooting

## Cannot set or use the root password

```bash
sudo passwd root
su -
```

Use `sudo`, not a plain `passwd root`. If `sudo` is refused, check that your user is in the `sudo` group:

```bash
groups
```

## Cinnamon is not offered at login

- Confirm the package is installed: `dpkg -l | grep cinnamon`
- Reboot.
- At the login screen, select the gear icon **before** entering your password, then choose **Cinnamon**.

## A new user's full name is missing

Use `-c` with `useradd`:

```bash
sudo useradd -m -c "Alex Smith" -s /bin/bash asmith12
getent passwd asmith12
```

## `chromium` installs something different

On Ubuntu 24.04 `chromium` is a transitional package that installs the Chromium **snap**. `which chromium-browser` still returns a path, and `snap list chromium` confirms the install.

## `xplayer` is not found on Mint

Linux Mint 22 replaced xplayer with **Celluloid**:

```bash
sudo apt install celluloid
```

## "Upgrades deferred due to phasing"

Ubuntu rolls some updates out gradually. Those packages are held back for a while and are installed by a later `apt upgrade`. It is not an error.

## `Permission denied` when running the script

The file is not executable:

```bash
chmod +x sysinfo.sh
ls -l sysinfo.sh
```

## `bad interpreter` or `^M` errors

The script was saved with Windows line endings. Convert it:

```bash
sed -i 's/\r$//' sysinfo.sh
```

## "Unit ... could not be found"

This is the expected result for a service name that does not exist. The message is also written to `sysinfo-output.txt`. Use the full unit name, for example `accounts-daemon.service`, and list real ones with:

```bash
systemctl list-units --type=service
```

## `sysinfo-output.txt` is not created or is owned by root

The script appends to `sysinfo-output.txt` in the **current directory**, and `sudo` makes the file owned by root. Run the script from a directory you can write to, such as your home directory:

```bash
cd ~
sudo ./sysinfo.sh
```

## Garbled characters such as `doesnâ€™t` in service logs

Some systemd log lines contain a typographic apostrophe. A terminal or file viewer that is not set to UTF-8 shows it as `â€™`. The log itself is fine.
