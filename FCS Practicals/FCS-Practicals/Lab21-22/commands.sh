#!/bin/bash
# Lab21-22: Creating and Synchronising a GitHub Repository

# 1. Optional SSH key generation
# ssh-keygen -t ed25519 -C "you@example.com"
# cat ~/.ssh/id_ed25519.pub

# 2. Link local repository and push to GitHub
cd ~/GitLab || exit
git branch -M main
git remote add origin https://github.com/Yuvraj2626/lab-practical-26CSE0107.git
git remote -v
git push -u origin main

# 3. Pull changes made on GitHub
git pull origin main
cat notes.txt

# 4. Clone the repository into a new folder
cd ~ || exit
git clone https://github.com/Yuvraj2626/lab-practical-26CSE0107.git CloneCopy
cd CloneCopy || exit
git log --oneline
