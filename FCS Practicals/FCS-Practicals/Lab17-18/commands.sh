#!/bin/bash
# Lab17-18: Basics of Version Control using Git

# 1. Configuration
git --version
git config --global user.name "Yuvraj"
git config --global user.email "you@example.com"
git config --list

# 2. Create repository and make first commit
mkdir -p GitLab
cd GitLab || exit
git init
echo "Version 1" > notes.txt
git status
git add notes.txt
git status
git commit -m "Initial commit: add notes.txt"

# 3. Make and record a second change
echo "Version 2" >> notes.txt
git diff
git add notes.txt
git commit -m "Update notes to version 2"

# 4. View commit history
git log
git log --oneline
git show HEAD
