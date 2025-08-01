# Linux Missions for Kids 👩‍💻👦

Turn your old hardware into a Linux-powered learning lab for kids!  
This 5-part mission series helps children learn real terminal skills — safely and hands-on.

## 🔍 What's Included

| Mission | Focus | Skills Taught |
|--------|-------|---------------|
| 1 | Terminal Basics | `pwd`, `cd`, `mkdir`, `touch`, `nano` |
| 2 | Hidden Files & Structure | `ls -a`, `mv`, `cp`, `chmod` |
| 3 | Scripting | `bash`, `$USER`, `read`, `chmod +x` |
| 4 | Text Analysis | `grep`, `find`, `wc`, `uniq`, `sort` |
| 5 | Memory Upgrade | `free`, `dmidecode`, shutdown, reboot |

Each mission is a `.txt` file that appears at login. Kids complete tasks and submit `.tar.gz` reports for instructor review.

## 🧑‍🏫 Instructor Guide

### Prerequisites:
- Ubuntu 25.04 or compatible distro
- Some Linux command line experience (intermediate level)
- Child accounts created (non-sudo, with controlled sudo access for specific tools)

### Deploy Missions:

1. Log in as your admin account
2. Copy mission script (e.g., `deploy_mission2.sh`)
3. Run it:
```bash
chmod +x deploy_mission2.sh
./deploy_mission2.sh
