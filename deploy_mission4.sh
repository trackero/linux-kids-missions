#!/bin/bash

# ===[ Config ]===
MISSION_NUMBER=4
MISSION_FILE="mission${MISSION_NUMBER}.txt"
MISSION_TEMPLATE_PATH="/opt/kidmissions/${MISSION_FILE}"

# ===[ Mission Template ]===
MISSION_TEMPLATE=$(cat <<'EOF'
Mission 4: Data Leak Investigation 🕵️‍♀️

Goal: Learn how to search for information using the command line.
You’ll analyze mysterious `.log` files to discover secrets using tools like grep, find, and wc.

---

STEP 1: Create Your Investigation Lab

Start by opening the terminal:

    mkdir datalab
    cd datalab

Now download the mission log files (your instructor will provide these if needed).
For now, we’ll simulate it:

    echo "user1 failed login at 10:01" >> secure.log
    echo "user2 failed login at 10:05" >> secure.log
    echo "user1 successful login at 10:08" >> secure.log
    echo "admin accessed root at 10:11" >> secure.log
    echo "user1 downloaded secret_file.txt at 10:15" >> secure.log
    echo "user3 attempted access at 10:17" >> secure.log

---

STEP 2: Read the Log File

View the file using:

    cat secure.log

Try this too:

    head secure.log
    tail secure.log
    wc -l secure.log

These help you inspect large files.

---

STEP 3: Find Suspicious Entries

Use `grep` to search:

    grep "user1" secure.log

Try this:

    grep "failed" secure.log

You can combine commands too:

    grep "user1" secure.log | grep "download"

---

STEP 4: Count Unique Entries

Find how many different users are mentioned:

    cut -d " " -f1 secure.log | sort | uniq

Try counting them:

    cut -d " " -f1 secure.log | sort | uniq | wc -l

---

STEP 5: Find All `.log` Files (for later)

Run this to see how to search by filename:

    find . -name "*.log"

It will show you all log files in this folder and subfolders.

---

STEP 6: Save Your Report

Create a report file to explain what you found:

    nano report.txt

Answer these:
- How many failed login attempts were there?
- Which users had the most activity?
- What file did user1 download?

---

STEP 7: Submit Your Mission

Go back one folder and package your work:

    cd ..
    tar -czvf mission4.tar.gz datalab

---

🎉 Mission Complete!

You used:
- grep, wc, cut, head, tail, uniq, sort
- find to locate files
- created a mission report

Submit your file:
    /home/YOURNAME/mission4.tar.gz

Ready for the next level? See you in Mission 5!
EOF
)

# ===[ Deploy Base Template ]===
echo "$MISSION_TEMPLATE" | sudo tee "$MISSION_TEMPLATE_PATH" > /dev/null
sudo chmod 644 "$MISSION_TEMPLATE_PATH"
sudo chown root:root "$MISSION_TEMPLATE_PATH"

# ===[ Deploy Per-User Files and .bashrc Update ]===
for user in $(ls /home); do
  HOME_DIR="/home/$user"
  PERSONALIZED_FILE="/opt/kidmissions/mission${MISSION_NUMBER}-${user}.txt"

  if id "$user" >/dev/null 2>&1; then
    # Create personalized mission with name inserted
    sed "s/YOURNAME/$user/g" "$MISSION_TEMPLATE_PATH" | sudo tee "$PERSONALIZED_FILE" > /dev/null
    sudo chmod 644 "$PERSONALIZED_FILE"
    sudo chown root:root "$PERSONALIZED_FILE"

    # Add login display (skip if already present)
    BASHRC="$HOME_DIR/.bashrc"
    DISPLAY_LINE="if [ -f /opt/kidmissions/mission${MISSION_NUMBER}-${user}.txt ]; then cat /opt/kidmissions/mission${MISSION_NUMBER}-${user}.txt; fi"

    grep -q "$DISPLAY_LINE" "$BASHRC" || echo "$DISPLAY_LINE" | sudo tee -a "$BASHRC" > /dev/null
    sudo chown "$user:$user" "$BASHRC"
  fi
done

echo "✅ Mission ${MISSION_NUMBER} deployed and set to display on login."
