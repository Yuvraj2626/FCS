#!/bin/bash
# Lab21-22: System Performance Monitoring in Linux

echo "=== 1. top (Snapshot of running processes) ==="
top -b -n 1 | head -n 12

echo ""
echo "=== 2. vmstat (Virtual Memory & CPU Activity) ==="
vmstat 1 3

echo ""
echo "=== 3. iostat (CPU & Disk I/O Statistics - requires sysstat) ==="
iostat -xz 1 1

echo ""
echo "=== 4. free (RAM and Swap Memory Usage) ==="
free -ht

# Note: Run 'htop' interactively in the terminal to view live colorized meters.
