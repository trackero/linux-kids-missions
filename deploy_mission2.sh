#!/bin/bash

# ===[ Configuration ]===
MISSION_NUMBER=2
MISSION_FILE="mission${MISSION_NUMBER}.txt"
MISSION_TEMPLATE_PATH="/opt/kidmissions/${MISSION_FILE}"

# ===[ Mission 2 Template with Placeholder ]===
MISSION_TEMPLATE=$(cat <<'EOF'
Mission 2: Secret Files and Hidden Powers

Goal: Learn how to create, copy, move, rename, and hide files and folders.
You’ll also explore how Linux organizes its system using folders.

---

🕵️‍♂️ STORY:
You’ve just been hired as a Junior Cyber Agent.
Your task: build a secret folder, hide important files, and organize your mission logs.
Let’s begin.

---

STEP 1: Review Your Current Location

First, open your terminal and type:

    pwd

This shows you where you are in the computer — your "home base."

You should see something like:
/home/YOURNAME

---

STEP 2: Build Your Secret Mission Folder

Now create a folder called agentHQ:

    mkdir agentHQ

Go into it:

    cd agentHQ

This is your secret headquarters for today's mission.

---

STEP 3: Create Hidden Files

Create a normal file and a hidden file:

    touch mission_brief.txt .secret.txt

❗ Files that start with a `.` (dot) are hidden by default in Linux.

Check what you see with:

    ls
    ls -a

---

STEP 4: Write a Secret Note

Let’s write into .secret.txt:

    echo "The password is swordfish" > .secret.txt

Then view it with:

    cat .secret.txt

You just created and read a hidden message!

---

STEP 5: Make Subfolders and Organize

Inside agentHQ, make folders to organize your logs:

    mkdir logs missions intel

Now move mission_brief.txt into the missions folder:

    mv mission_brief.txt missions/

Make a copy of .secret.txt and place it in intel:

    cp .secret.txt intel/decoded_secret.txt

---

STEP 6: Rename and Inspect

Rename agentHQ to agentX:

    cd ..
    mv agentHQ agentX

Check that it was renamed:

    ls

---

STEP 7: See What’s Inside

Use the tree command to view your structure:

    tree agentX

It will show a nice folder layout.

---

STEP 8: Protect Your Secret

Let’s change the permissions of your secret so only you can read it:

    chmod 600 agentX/intel/decoded_secret.txt

Check permissions using:

    ls -l agentX/intel/

---

STEP 9: Package the Whole Thing

Compress your mission folder:

    tar -czvf agentX.tar.gz agentX

---

🎉 MISSION COMPLETE!

Tell your instructor to check:
/home/YOURNAME/agentX.tar.gz

See you in Mission 3!
EOF
)

# ===[ Write the Shared Template ]===
echo "$MISSION_TEMPLATE" | sudo tee "$MISSION_TEMPLATE_PATH" > /dev/null
sudo chmod 644 "$MISSION_TEMPLATE_PATH"
sudo chown root:root "$MISSION_TEMPLATE_PATH"

# ===[ Deploy Personalized Missions and Bashrc Update ]===
for user in $(ls /home); do
  HOME_DIR="/home/$user"
  PERSONALIZED_FILE="/opt/kidmissions/mission${MISSION_NUMBER}-${user}.txt"

  # Skip system users if needed (adjust filter as necessary)
  if id "$user" >/dev/null 2>&1; then
    # Generate personalized mission file
    sed "s/YOURNAME/$user/g" "$MISSION_TEMPLATE_PATH" | sudo tee "$PERSONALIZED_FILE" > /dev/null
    sudo chmod 644 "$PERSONALIZED_FILE"
    sudo chown root:root "$PERSONALIZED_FILE"

    # Update .bashrc to show personalized mission file at login
    BASHRC="$HOME_DIR/.bashrc"
    DISPLAY_LINE="if [ -f /opt/kidmissions/mission${MISSION_NUMBER}-${user}.txt ]; then cat /opt/kidmissions/mission${MISSION_NUMBER}-${user}.txt; fi"

    grep -q "$DISPLAY_LINE" "$BASHRC" || echo "$DISPLAY_LINE" | sudo tee -a "$BASHRC" > /dev/null
    sudo chown "$user:$user" "$BASHRC"
  fi
done

echo "✅ Mission $MISSION_NUMBER deployed with personalized login prompts."
