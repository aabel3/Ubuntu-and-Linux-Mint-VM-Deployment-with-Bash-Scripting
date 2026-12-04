# Verification

## VM checks

| Check | Command | Expected | Evidence |
|---|---|---|---|
| Ubuntu hostname | `hostname` | `<username>-ubu` | [02](../screenshots/02-ubuntu-hostname.png) |
| Ubuntu release and desktop | System Info | Ubuntu 24.04 LTS, Cinnamon 6.0 | [03](../screenshots/03-ubuntu-system-info.png) |
| Ubuntu updated | `sudo apt update && sudo apt upgrade` | no errors | [04](../screenshots/04-ubuntu-apt-update.png) |
| Ubuntu root login | `su -` then `whoami` | `root` | [05](../screenshots/05-ubuntu-root-login.png) |
| Chromium installed | `sudo apt install chromium` | already the newest version | [06](../screenshots/06-ubuntu-chromium.png) |
| Extra users | `grep asmith12 /etc/passwd` | UID 1001, home `/home/asmith12` | [07](../screenshots/07-ubuntu-new-users.png) |
| Mint hostname | `hostname` | `<username>-mint` | [09](../screenshots/09-mint-hostname.png) |
| Mint updated | `sudo apt update && sudo apt upgrade` | no errors | [10](../screenshots/10-mint-apt-update.png) |
| Mint root login | `su -` then `whoami` | `root` | [11](../screenshots/11-mint-root-login.png) |
| Media player | `sudo apt install celluloid` | already the newest version | [12](../screenshots/12-mint-celluloid.png) |

## Script test cases

Run each case on the Ubuntu VM. The screenshots show `sysinfo-advanced.sh` saved as `sysinfo.bash`.

### 1. Script not executable

```bash
./sysinfo.sh
```

```
bash: ./sysinfo.sh: Permission denied
```

Fix with `chmod +x sysinfo.sh`. Evidence: [13](../screenshots/13-script-not-executable.png).

### 2. Run without sudo

```bash
./sysinfo.sh
```

```
This script must be run as root. Please use sudo.
```

Exit code `1`. The basic script prints `You must run this script with root privileges. Please use sudo`.

### 3. Invalid menu choice

```bash
sudo ./sysinfo.sh
```

Enter `C`, then `5`, then `A`. Each invalid answer prints the error and shows the menu again. `A` is accepted. Evidence: [14](../screenshots/14-script-invalid-choice.png).

### 4. Option A with a valid user

Choose `A`, then enter `asmith12`:

```
The UID of user asmith12 is: 1001
```

`jjones34` returns `1002`. Evidence: [16](../screenshots/16-script-uid-lookup.png).

### 5. Option A with an unknown user

Choose `A`, then enter `ness`:

```
Error: User 'ness' not found.
```

Exit code `2`. Evidence: [15](../screenshots/15-script-user-not-found.png).

### 6. Option B with a valid service

Choose `B`, then enter `accounts-daemon.service`:

```
● accounts-daemon.service - Accounts Service
     Loaded: loaded (/usr/lib/systemd/system/accounts-daemon.service; enabled; preset: enabled)
     Active: active (running) since ...
```

Evidence: [18](../screenshots/18-script-service-status.png).

### 7. Option B with an unknown service

Choose `B`, then enter `firefox-2002`:

```
Unit firefox-2002.service could not be found.
```

Evidence: [17](../screenshots/17-script-service-not-found.png).

### 8. Output file

```bash
cat sysinfo-output.txt
```

The file holds every result from the runs above, in order. A real log is in [examples/sysinfo-output.txt](../examples/sysinfo-output.txt).

## Final checklist

- [ ] Both hostnames match the VM names
- [ ] Both systems are fully updated
- [ ] `su -` works on both VMs
- [ ] Chromium and Celluloid are installed
- [ ] `asmith12` and `jjones34` exist and can log in
- [ ] The script rejects invalid input and logs all output
