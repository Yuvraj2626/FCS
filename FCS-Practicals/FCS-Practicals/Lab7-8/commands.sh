#!/bin/bash
# Lab7-8: Directory-Oriented Commands (cd, pwd, mkdir, rmdir)

# 1. Print Working Directory
pwd
pwd -P

# 2. Make Directories with Options
mkdir -v LabWork
mkdir -pv Project/src/include
mkdir -m 700 SecureDir
ls -ld SecureDir

# 3. Navigation Shortcuts
cd Project/src/include || exit
pwd
cd - || exit

# 4. Remove Empty Directories
rmdir -v LabWork
rmdir -pv Project/src/include
rmdir -v SecureDir
