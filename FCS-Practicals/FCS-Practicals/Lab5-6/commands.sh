#!/bin/bash
# Lab5-6: Basic Commands of Linux OS

# 1. Navigation and Listing
ls -la
ls -lh

# 2. File Manipulation (cp, mv, rm)
touch sample.txt
cp sample.txt backup_sample.txt
ls
mv backup_sample.txt renamed_sample.txt
ls
rm renamed_sample.txt sample.txt

# 3. Viewing File Contents (cat, less)
# cat -n first.c
# less first.c

# 4. Locating and Describing Commands
whereis gcc
whereis ls
whatis ls
whatis cp
whatis cat
