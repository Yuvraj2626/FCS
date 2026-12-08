#!/bin/bash
# Lab1-2: Basic Linux Commands and Installation of GCC on Linux

# 1. Verify if GCC is installed
gcc --version

# 2. Install GCC on Ubuntu/Debian (uncomment if not installed)
# sudo apt update
# sudo apt install -y build-essential
# gcc --version

# 3. Basic Linux Commands
ls -l ~
mkdir -p PracticalFolder
cd PracticalFolder || exit
pwd
uname -a
ps
echo "Welcome to Fundamentals of Computer Science Lab"
