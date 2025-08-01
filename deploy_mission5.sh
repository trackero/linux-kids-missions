#!/bin/bash

# ===[ Config ]===
MISSION_NUMBER=5
MISSION_FILE="mission${MISSION_NUMBER}.txt"
MISSION_TEMPLATE_PATH="/opt/kidmissions/${MISSION_FILE}"

# ===[ Mission Template ]===
MISSION_TEMPLATE=$(cat <<'EOF'
Mission 5: Memory Upgrade Ops 💾

Goal: Learn how to check your system’s memory (RAM), physically upgrade it, and verify the upgrade worked.

This mission includes both command-line skills AND real-world hardware experience!

---

STEP 1: What Is RAM?

RAM stands for **Random Access Memory**. It helps your computer multitask — the more you have, the smoother things run.

---

STEP 2: Check How Much RAM You Have Now

Use this command:

    free -h

This shows your current memory in human-readable format.

Next, try this:

    grep MemTotal /proc/meminfo

It shows the exact total memory in kilobytes.

Optional: use a cool live viewer:

    top

To quit `top`, press `q`.

---

STEP 3: Get RAM Details from the Hardware

Run:

    sudo dmidecode --type memory | less

This gives you info about your memory slots (how many are used, how big they are, etc.).

❗ Ask your instructor to run this with you if `sudo` is restricted.

You can also check with:

    lshw -short -C memory

If `lshw` isn’t installed, ask your instructor to help you run it once.

---

STEP 4: Write Down What You Find

Open a log file:

    nano before_upgrade.txt

Answer these:
- How much RAM do you have?
- How many slots are filled?
- Is your system using 1 stick or 2?
- What is the total and available memory?

Save the file when you're done.

---

STEP 5: Power Down the System

💻 Shut down cleanly:

    sudo shutdown now

Wait for the system to turn off.

Then, carefully:
- Unplug the machine
- Open the case
- Add the new RAM stick(s) as instructed
- Close it up and plug it back in

---

STEP 6: Power Up and Recheck

Log back in and run:

    free -h
    grep MemTotal /proc/meminfo

You should see more RAM than before!

Open a new file:

    nano after_upgrade.txt

Answer:
- How much RAM do you have now?
- Did the upgrade succeed?

---

STEP 7: Submit Your Mission

Create a new folder:

    mkdir ramreport
    mv before_upgrade.txt after_upgrade.txt ramreport/

Compress your report:

    tar -czvf mission5.tar.gz ramreport

---

🎉 Mission Complete!

You:
- Investigated memory with CLI tools
- Opened your machine and installed hardware
- Verified system upgrades and submitted your log

Tell your instructor to check:
    /home/YOURNAME/mission5.tar.gz

See you in Mission 6!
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
    # Create personalized mission
    sed "s/YOURNAME/$user/g" "$MISSION_TEMPLATE_PATH" | sudo tee "$PERSONALIZED_FILE" > /dev/null
    sudo chmod 644 "$PERSONALIZED_FILE"
    sudo chown root:root "$PERSONALIZED_FILE"

    # Add mission to .bashrc if not already present
    BASHRC="$HOME_DIR/.bashrc"
    DISPLAY_LINE="if [ -f /opt/kidmissions/mission${MISSION_NUMBER}-${user}.txt ]; then cat /opt/kidmissions/mission${MISSION_NUMBER}-${user}.txt; fi"

    grep -q "$DISPLAY_LINE" "$BASHRC" || echo "$DISPLAY_LINE" | sudo tee -a "$BASHRC" > /dev/null
    sudo chown "$user:$user" "$BASHRC"
  fi
done

echo "✅ Mission ${MISSION_NUMBER} deployed and set to display on login."
