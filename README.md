# Ubuntu and Linux Mint VM Deployment with Bash Scripting

A hands-on **Linux system administration** project that deploys an **Ubuntu 24.04 LTS** VM and a **Linux Mint 22.2** VM on a **KVM** host with **virt-manager**, completes the usual **post-install tasks** (updates, root access, packages, extra users) and adds a **Bash script** that looks up a user's **UID** or reports the status of a **systemd service**, logging everything it prints to a file.

![Platform](https://img.shields.io/badge/Platform-Ubuntu%2024.04%20%7C%20Linux%20Mint%2022.2-E95420)
![Virtualization](https://img.shields.io/badge/Virtualization-KVM%20%7C%20virt--manager-1565C0)
![Scripting](https://img.shields.io/badge/Scripting-Bash-2E7D32)

**Last updated:** December 3, 2026

---

## 📚 Project Objectives

- Create two virtual machines in virt-manager and install Ubuntu 24.04 LTS (minimal install) and Linux Mint 22.2 Cinnamon
- Name each VM and hostname after the user (`<username>-ubu`, `<username>-mint`)
- Install the Cinnamon desktop on Ubuntu and confirm the session
- Update both systems, enable root login and install a package on each (Chromium on Ubuntu, a media player on Mint)
- Create two additional user accounts on Ubuntu and verify them in `/etc/passwd`
- Write a Bash script that must run as root, loops until the menu choice is valid, then either prints a user's UID or shows a service's status
- Handle bad input (invalid menu choice, unknown user, unknown service) and write all output to both the screen and a log file

---

## 🗺️ Architecture

[![VM deployment and script flow](docs/images/architecture.svg)](docs/images/architecture.svg)

---

## 📂 Repository Layout

```
Ubuntu-Mint-VM-Deployment-and-Bash-Scripting/
├── README.md
├── .gitignore
├── docs/
│   ├── images/architecture.svg
│   ├── architecture.md             # VMs, packages, accounts and script design
│   ├── setup.md                    # full step-by-step build
│   ├── verification.md             # VM checks and script test cases
│   └── troubleshooting.md
├── examples/
│   └── sysinfo-output.txt          # real log produced by the script
├── screenshots/                    # evidence of the finished build
└── scripts/
    ├── sysinfo-basic.sh            # if/while version
    └── sysinfo-advanced.sh         # functions + case version
```

---

## 🧰 Requirements

- A Linux host with KVM/QEMU and **virt-manager** installed, and hardware virtualization enabled
- Ubuntu 24.04 LTS and Linux Mint 22.2 Cinnamon ISO images
- At least 8 GB of free RAM and 60 GB of free disk for the two VMs
- An existing virtual network (NAT is fine) so both VMs can reach the package mirrors

---

## ⚙️ Setup

The full walkthrough is in [docs/setup.md](docs/setup.md). In short:

1. Create the Ubuntu VM in virt-manager and install Ubuntu with the **minimal installation** option.
2. Update the system, set the root password and install the Cinnamon desktop.
3. Install Chromium and create the two extra users.
4. Create the Mint VM and install Linux Mint with multimedia codecs unchecked.
5. Update Mint, set the root password and install the media player.
6. Copy a script from [scripts/](scripts/) to the Ubuntu VM, make it executable and run it with `sudo`.

---

## 🖥️ Configuration

### Virtual machines

| Setting | Ubuntu VM | Mint VM |
|---|---|---|
| Name and hostname | `<username>-ubu` | `<username>-mint` |
| OS | Ubuntu 24.04 LTS, minimal install | Linux Mint 22.2 Cinnamon |
| Desktop | Cinnamon 6.0 (installed after) | Cinnamon (included) |
| Memory | 4 GB | 4 GB |
| Disk | 30 GB | 25 GB |
| Extra package | Chromium (snap) | Celluloid |
| Extra users | `asmith12`, `jjones34` | none |

### Script behavior

| Item | Value |
|---|---|
| Run as | root (`sudo ./sysinfo-advanced.sh`) |
| Menu | `A` = UID of a user, `B` = status of a service (upper or lower case) |
| Log file | `sysinfo-output.txt` in the current directory |
| Exit codes | `0` success, `1` not root, `2` user not found |

---

## ✅ Usage & Verification

Run either script as root. Each prompt re-asks until the choice is valid.

```bash
chmod +x scripts/sysinfo-advanced.sh
sudo ./scripts/sysinfo-advanced.sh
```

**Option A, user found:**

```
Please choose an option:
A) Print the UID of a user
B) Check the status of a system service
Enter your choice (A/B): A
Enter the username to find the UID: asmith12
The UID of user asmith12 is: 1001
```

**Option A, user not found:**

```
Enter the username to find the UID: ness
Error: User 'ness' not found.
```

**Option B, unknown service:**

```
Enter the name of the system service to check: firefox-2002
Unit firefox-2002.service could not be found.
```

All eight test cases, plus the VM checks, are in [docs/verification.md](docs/verification.md).

---

## 🔍 How It Works

1. The script checks that it is running as root and exits with code `1` if not.
2. A menu loop asks for `A` or `B` and repeats until the answer is valid.
3. **Option A** reads the username, looks for `^username:` in `/etc/passwd` and prints the third field (the UID). An unknown user prints an error and exits with code `2`.
4. **Option B** reads a service name and runs `systemctl status` with errors merged into the output, so a missing unit is reported too.
5. Every result goes through `tee -a`, so it shows on screen and is appended to `sysinfo-output.txt`.

`sysinfo-basic.sh` does this with `if` and `while`; `sysinfo-advanced.sh` splits it into `uid` and `service` functions with a `case` menu.

---

## 🖼️ Screenshots

| | |
|---|---|
| ![Ubuntu with Cinnamon](screenshots/01-ubuntu-cinnamon-desktop.png) **Ubuntu running Cinnamon** | ![Ubuntu system info](screenshots/03-ubuntu-system-info.png) **Ubuntu 24.04.3 with Cinnamon 6.0.4** |
| ![Chromium installed](screenshots/06-ubuntu-chromium.png) **Chromium on Ubuntu** | ![New users](screenshots/07-ubuntu-new-users.png) **Two new users in /etc/passwd** |
| ![Mint hostname](screenshots/09-mint-hostname.png) **Mint hostname** | ![Mint update](screenshots/10-mint-apt-update.png) **Mint updated** |
| ![Celluloid on Mint](screenshots/12-mint-celluloid.png) **Celluloid installed on Mint** | ![Invalid choice](screenshots/14-script-invalid-choice.png) **Script rejecting an invalid choice** |
| ![UID lookup](screenshots/16-script-uid-lookup.png) **UID lookup for both users** | ![Service status](screenshots/18-script-service-status.png) **Service status output** |

All 18 screenshots are in [screenshots/](screenshots/).

---

## 🧹 Cleanup

Shut the VMs down and remove them (and their disks) from virt-manager, or from the command line:

```bash
virsh destroy <username>-ubu && virsh undefine <username>-ubu --remove-all-storage
virsh destroy <username>-mint && virsh undefine <username>-mint --remove-all-storage
```

---

## 🔐 Security Notes

- Enabling the **root password** and using `su -` is for the lab only. On a real system, leave root locked and use `sudo`.
- The two extra users have example names and throw-away passwords. Use strong, unique passwords for anything real.
- The scripts only read `/etc/passwd` and run `systemctl status`. They do not change the system.
- `sysinfo-output.txt` is created by root and can include service logs, so check it before sharing.

---

## 📖 References

- [Ubuntu Desktop download](https://ubuntu.com/download/desktop)
- [Linux Mint download](https://linuxmint.com/download.php)
- [virt-manager](https://virt-manager.org/)
- [systemctl manual](https://www.freedesktop.org/software/systemd/man/latest/systemctl.html)
- [Bash reference manual](https://www.gnu.org/software/bash/manual/bash.html)
