#!/bin/bash
# Lab25-26: Creating and Configuring a Cloud Virtual Machine

# 1. Connect over SSH from local machine
# chmod 400 mykey.pem
# ssh -i mykey.pem ubuntu@<public-ip-address>

# 2. Basic Linux operations inside the Cloud VM
uname -a
lsb_release -a
free -h
df -h
nproc

# 3. Install GCC and verify
# sudo apt update
# sudo apt install -y gcc
gcc --version

# 4. File operations
mkdir -p CloudLab && cd CloudLab || exit
echo "Hello from the cloud" > hello.txt
cat hello.txt
cd ~ || exit
