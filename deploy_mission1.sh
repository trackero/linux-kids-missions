#!/bin/bash

# Define mission content as a HEREDOC
MISSION_TEXT=$(cat <<'EOF'
Mission 1: Welcome to the Linux Terminal!

Goal: Learn how to use the terminal to explore your computer and create files and folders.

🧠 What is the Terminal?
The terminal is like talking to your computer using words instead of clicking with a mouse.
You’ll type commands — special words that tell the computer what to do.

Let’s begin!

---

STEP 1: Open the Terminal
🖥️ Click the black terminal icon on the desktop or press Ctrl + Alt + T to open it.

STEP 2: See Where You Are
Type this command and press Enter:

    pwd

This stands for "Print Working Directory". It tells you the folder you’re in right now.
Your terminal should show something like: /home/YOURNAME

STEP 3: Look Around
Now, let’s see what’s inside the folder. Type:

    ls

This stands for "list". It shows the files and folders in the current location.

STEP 4: Create a Folder
Let’s make a new folder to keep your work organized. Type:

    mkdir mission1

This stands for "make directory". You just made a folder named mission1!

STEP 5: Go Inside Your Folder
Now let’s go into that folder. Type:

    cd mission1

"cd" means "change directory". Now you are working inside the mission1 folder.

STEP 6: Make Some Files
Now let’s make 3 empty files. Type this all on one line:

    touch notes.txt tools.txt summary.txt

"touch" creates empty files. You just made 3!

STEP 7: Look at What You Made
Type:

    ls

Now you’ll see the three files you made!

STEP 8: Write Something
Let’s add a note inside one of the files. Type:

    nano notes.txt

This opens a simple editor.
Type this sentence:
    My name is ___ and this is my first Linux mission!

When you're done:
- Press Ctrl + O (letter O) to save
- Press Enter to confirm
- Then press Ctrl + X to exit

STEP 9: Package Your Work
Now we’ll put all your files into one file for your instructor to check. Type:

    cd ..
    tar -czvf mission1.tar.gz mission1

This says: go back one folder, and "compress" the mission1 folder into one file called mission1.tar.gz.

STEP 10: Mission Complete!
You did it! 🎉 You explored, created, and edited files using only the terminal!

Tell your instructor to check your file:
    /home/YOURNAME/mission1.tar.gz

Stay tuned for Mission 2!
EOF
)

# Create /opt/kidmissions with correct permissions
sudo mkdir -p /opt/kidmissions
echo "$MISSION_TEXT" | sudo tee /opt/kidmissions/mission1.txt > /dev/null
sudo chmod 644 /opt/kidmissions/mission1.txt
sudo chown root:root /opt/kidmissions/mission1.txt

# Detect all non-root users with home directories under /home
KID_USERS=$(ls /home)

# Update each user's .bashrc and personalize the mission file
for user in $KID_USERS; do
  HOME_DIR="/home/$user"
  if id "$user" >/dev/null 2>&1; then
    # Add cat line if not already present
    grep -q "/opt/kidmissions/mission1.txt" "$HOME_DIR/.bashrc" || \
    echo 'if [ -f /opt/kidmissions/mission1.txt ]; then cat /opt/kidmissions/mission1.txt; fi' | sudo tee -a "$HOME_DIR/.bashrc" > /dev/null

    # Fix ownership
    sudo chown "$user:$user" "$HOME_DIR/.bashrc"

    # Create personalized copy of the mission
    sed "s/YOURNAME/$user/g" /opt/kidmissions/mission1.txt | sudo tee "/opt/kidmissions/mission1-$user.txt" > /dev/null
    sudo chmod 644 "/opt/kidmissions/mission1-$user.txt"
  fi
done

echo "✅ Mission 1 deployed to all detected users in /home/"
