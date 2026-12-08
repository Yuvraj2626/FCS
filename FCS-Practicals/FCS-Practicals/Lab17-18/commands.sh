#!/bin/bash
# Lab17-18: GitHub Repository Management

# Step 1: Add Remote GitHub Repository
git remote add origin https://github.com/YOUR_GITHUB_USERNAME/FoCS_Git_Lab.git
git remote -v

# Step 2: Push Local Commits to Remote
git branch -M main
git push -u origin main

# Step 3: Fetch and Pull Updates from Remote
git fetch origin
git pull origin main

# Step 4: Clone a Remote Repository
git clone https://github.com/YOUR_GITHUB_USERNAME/FoCS_Git_Lab.git FoCS_Cloned_Repo
