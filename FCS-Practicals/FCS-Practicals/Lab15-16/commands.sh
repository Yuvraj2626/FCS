#!/bin/bash
# Lab15-16: Version Control with Git

# Step 1: Configure Global Git Identity
git config --global user.name "Yuvraj Singh"
git config --global user.email "YOUR_GITHUB_EMAIL"
git config --list

# Step 2: Create Project Directory and Initialize Repository
mkdir -p FoCS_Git_Lab
cd FoCS_Git_Lab || exit
git init

# Step 3: Create Files and Check Status
echo "# FoCS Practical Repository" > README.md
echo "int main() { return 0; }" > main.c
git status

# Step 4: Stage Files
git add README.md main.c
git status

# Step 5: Commit Staged Changes
git commit -m "Initial commit: Added README.md and main.c"

# Step 6: Modify, Commit, and View History
echo "// Added documentation header" >> main.c
git add main.c
git commit -m "Updated main.c with documentation comment"
git log
git log --oneline
