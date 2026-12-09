#!/bin/bash
# Lab1-2: Installation, Configuration and Customisation of Linux

# 1. Update and upgrade the system
# sudo apt update
# sudo apt upgrade -y

# 2. Check system information
lsb_release -a
uname -r
hostnamectl
timedatectl

# 3. Configure hostname, time zone, and user account
# sudo hostnamectl set-hostname labpc
# sudo timedatectl set-timezone Asia/Kolkata
# sudo adduser labuser
# id labuser

# 4. Customise shell prompt and alias (add to ~/.bashrc and run: source ~/.bashrc)
alias ll='ls -alF'
export PS1='\u@\h:\w\$ '
