#!/bin/bash
# Lab19-20: Cloud Virtual Machine SSH Configuration and Verification

# Step 1: Generate SSH Key Pair (ED25519)
ssh-keygen -t ed25519 -C "YOUR_GITHUB_EMAIL"

# Step 2: Restrict private key permissions
chmod 400 ~/.ssh/id_ed25519

# Step 3: Connect to the Cloud Linux VM via SSH
# Replace 203.0.113.25 with your actual VM public IP address
ssh -i ~/.ssh/id_ed25519 ubuntu@203.0.113.25

# Step 4: Verify CPU and Hypervisor inside the VM
# lscpu | grep -E "Model name|CPU\(s\)|Hypervisor"
