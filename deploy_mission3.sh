#!/bin/bash

# ===[ Config ]===
MISSION_NUMBER=3
MISSION_FILE="mission${MISSION_NUMBER}.txt"
MISSION_TEMPLATE_PATH="/opt/kidmissions/${MISSION_FILE}"

# ===[ Mission Template ]===
MISSION_TEMPLATE=$(cat <<'EOF'
Mission 3: Write Your First Linux Script

Goal: Create and run your first shell script — a small program written by YOU!

---

STEP 1: What is a Script?

A script is a text file with a list of commands that the computer can run for you.
It's like writing a recipe the computer will follow.

---

STEP 2: Create a Folder

Open the terminal and run:

    mkdir scriptlab
    cd scriptlab

---

STEP 3: Create Your First Script File

Now create a script file:

    nano greet.sh

Type this inside the file (you can copy/paste or type it):

----------------------------
#!/bin/bash
echo "👋 Hello, Agent $USER!"
read -p "What is your code name? " codename
echo "Welcome, $codename. Initializing mission..."
if [ "$codename" = "YOURNAME" ]; then
    echo "You have unlocked elite access!"
else
    echo "Standard clearance confirmed."
fi
----------------------------

Press:
- Ctrl + O, then Enter to save
- Ctrl + X to exit nano

---

STEP 4: Make the Script Executable

Give your script permission to run:

    chmod +x greet.sh

---

STEP 5: Run Your Script!

Now launch it:

    ./greet.sh

Try entering different code names to see what happens.

---

STEP 6: Add a Log

Create a mission log file and describe what your script does:

    nano mission3_log.txt

Write 2–3 lines explaining what your script says and does.

---

STEP 7: Package and Submit

Go back one directory and compress your work:

    cd ..
    tar -czvf mission3.tar.gz scriptlab

Now you're ready to submit to Command HQ.

---

🎉 Mission Complete!

You just:
- Wrote and ran your own Linux script
- Used variables, input, and conditions
- Logged your work like a real tech agent

Tell your instructor to check:
/home/YOURNAME/mission3.tar.gz

See you in Mission 4!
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

echo "✅ Mission ${MISSION_NUMBER} deployed and linked to terminal login."
