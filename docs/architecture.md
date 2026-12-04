# Architecture

![VM deployment and script flow](images/architecture.svg)

## Virtual machines

| | Ubuntu VM | Mint VM |
|---|---|---|
| Name and hostname | `<username>-ubu` | `<username>-mint` |
| OS | Ubuntu 24.04 LTS (minimal install) | Linux Mint 22.2 Cinnamon (Ubuntu 24.04 base) |
| Desktop | Cinnamon 6.0, added with `cinnamon-desktop-environment` | Cinnamon |
| Hypervisor | QEMU/KVM managed with virt-manager | same |
| Memory | 4 GB | 4 GB |
| Disk | 30 GB | 25 GB |
| Root login | root password set | root password set |
| Extra package | Chromium (snap) | Celluloid |
| Extra users | `asmith12` (UID 1001), `jjones34` (UID 1002) | none |

## Why these choices

- **Minimal install on Ubuntu**: keeps the base small. The desktop is added afterwards so the Cinnamon install is a documented step.
- **Cinnamon on Ubuntu**: gives the Ubuntu VM the same desktop as Mint, which makes the two easy to compare.
- **Celluloid on Mint**: `xplayer` was dropped from Mint 22, so the current Mint media player is used instead.
- **Chromium as a snap**: Ubuntu no longer ships Chromium as a `.deb`, so `apt install chromium` pulls the snap.

## Script design

| Part | `sysinfo-basic.sh` | `sysinfo-advanced.sh` |
|---|---|---|
| Root check | `whoami` compared to `root` | `$EUID` compared to `0` |
| Menu | `read` plus a `while` loop | `while true` plus `case` |
| UID lookup | inline `if grep` | `uid` function |
| Service status | inline | `service` function |
| Case handling | `sed` lowercases the answer | `case` matches `A\|a` and `B\|b` |
| Invalid choice | message, re-prompt, logged | message, re-prompt, logged |
| Unknown user | message, `exit 2` | message, `exit 2` |

### Exit codes

| Code | Meaning |
|---|---|
| `0` | finished normally (including an unknown service, which `systemctl` reports itself) |
| `1` | not run as root |
| `2` | user not found |

### Files

| File | Purpose |
|---|---|
| `sysinfo-output.txt` | log of everything the script prints, appended on every run, created in the current directory |
| [`examples/sysinfo-output.txt`](../examples/sysinfo-output.txt) | a real log from the test runs |
