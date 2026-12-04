# Setup

Step-by-step build of both VMs and the script. Replace `<username>` with your own username (for example `jdoe`).

## 1. Download the ISO images

| OS | Download | Notes |
|---|---|---|
| Ubuntu 24.04 LTS | <https://ubuntu.com/download/desktop> | about 6 GB |
| Linux Mint 22.2 Cinnamon | <https://linuxmint.com/download.php> | about 3 GB |

## 2. Create the Ubuntu VM

| Setting | Value |
|---|---|
| Name | `<username>-ubu` |
| Memory | 4096 MB |
| Disk | 30 GB |
| Network | existing virtual network |

1. Start virt-manager and select **Create a new virtual machine**.
2. Choose **Local install media (ISO image or CDROM)** and select the Ubuntu ISO.
3. Set the memory and disk from the table, pick the existing virtual network and name the VM `<username>-ubu`.
4. Select **Finish** to start the installer.

## 3. Install Ubuntu

1. Choose your language and keyboard layout.
2. Under **Updates and other software**, select **Minimal installation** and **Download updates while installing**.
3. Select **Erase disk and install Ubuntu**.
4. Set the computer name to `<username>-ubu` and create your user and password.
5. Reboot when the installer finishes.

## 4. Verify the install

```bash
hostname
whoami
lsb_release -a
```

The hostname should be `<username>-ubu`. See [screenshot 02](../screenshots/02-ubuntu-hostname.png).

## 5. Update the system

```bash
sudo apt update && sudo apt upgrade -y
```

See [screenshot 04](../screenshots/04-ubuntu-apt-update.png).

## 6. Set the root password and test it

```bash
sudo passwd root
su -
whoami
```

`whoami` should print `root`. See [screenshot 05](../screenshots/05-ubuntu-root-login.png). Type `exit` to go back to your own user.

## 7. Install the Cinnamon desktop

```bash
sudo apt install cinnamon-desktop-environment -y
sudo reboot
```

At the login screen, select the gear icon, choose **Cinnamon** and log in. Then confirm the session:

```bash
echo $XDG_CURRENT_DESKTOP
echo $DESKTOP_SESSION
```

Expected output: `X-Cinnamon` and `cinnamon`. Under **System Info**, the Cinnamon version is shown in [screenshot 03](../screenshots/03-ubuntu-system-info.png).

## 8. Install Chromium

```bash
sudo apt install chromium -y
which chromium-browser
```

On Ubuntu 24.04 this installs the **snap** through a transitional package, so apt selects `chromium-browser`. See [screenshot 06](../screenshots/06-ubuntu-chromium.png).

## 9. Create the two extra users

```bash
sudo useradd -m -c "Alex Smith" -s /bin/bash asmith12
sudo useradd -m -c "Jessica Jones" -s /bin/bash jjones34
sudo passwd asmith12
sudo passwd jjones34
```

| Option | Meaning |
|---|---|
| `-m` | create the home directory |
| `-c` | full name (comment field) |
| `-s` | login shell |

Check the accounts:

```bash
grep -E "^(asmith12|jjones34):" /etc/passwd
ls /home
```

The users in the screenshot were created with Cinnamon's **Users and Groups** tool, which calls `adduser`, so the comment field ends in `,,,`. See [screenshot 07](../screenshots/07-ubuntu-new-users.png). Both methods give the same result for this project.

Test each login:

```bash
su - asmith12
whoami
```

## 10. Create the Mint VM

| Setting | Value |
|---|---|
| Name | `<username>-mint` |
| Memory | 4096 MB |
| Disk | 25 GB |
| Network | existing virtual network |

Use the same virt-manager steps as for Ubuntu, but select the **Linux Mint** ISO.

## 11. Install Linux Mint

1. Wait for the live session, then double-click **Install Linux Mint**.
2. Choose your language and keyboard layout.
3. Leave **Install multimedia codecs** unchecked.
4. Select **Erase disk and install Linux Mint** and pick your timezone.
5. Set the computer name to `<username>-mint`, create your user and reboot.

## 12. Verify, update and set root on Mint

```bash
hostname
grep PRETTY_NAME /etc/os-release
sudo apt update && sudo apt upgrade -y
sudo passwd root
su -
whoami
```

See [screenshot 09](../screenshots/09-mint-hostname.png), [10](../screenshots/10-mint-apt-update.png) and [11](../screenshots/11-mint-root-login.png). The Mint update shows some packages as "deferred due to phasing". That is normal and they install on a later update.

## 13. Install a media player on Mint

Linux Mint 22 no longer ships **xplayer**. Its replacement is **Celluloid**:

```bash
sudo apt install celluloid -y
which celluloid
```

See [screenshot 12](../screenshots/12-mint-celluloid.png).

## 14. Add the script on the Ubuntu VM

Copy either script from [scripts/](../scripts/) to the Ubuntu VM, make it executable and run it:

```bash
nano sysinfo.sh
chmod +x sysinfo.sh
ls -l sysinfo.sh
sudo ./sysinfo.sh
```

Running it before `chmod +x` gives `Permission denied` ([screenshot 13](../screenshots/13-script-not-executable.png)). Test cases are in [verification.md](verification.md).
