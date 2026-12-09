#!/bin/bash
# Lab27-28: Virtualization - Verifying Virtual Machine Environment

echo "=== Detecting Hypervisor ==="
systemd-detect-virt

echo ""
echo "=== Hostname & Virtualization Details ==="
hostnamectl
