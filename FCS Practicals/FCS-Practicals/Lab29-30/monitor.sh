#!/bin/bash
# Lab29-30: Analysing System Performance on Linux

echo "=== 1. Baseline Snapshot (top) ==="
top -b -n 1 | head -n 15

echo ""
echo "=== 2. Virtual Memory & CPU Stats (vmstat) ==="
vmstat 2 5

echo ""
echo "=== 3. Memory Usage (free -h) ==="
free -h

echo ""
echo "=== 4. Top CPU & Memory Consuming Processes ==="
ps aux --sort=-%cpu | head -n 6
echo ""
ps aux --sort=-%mem | head -n 6

echo ""
echo "=== 5. Disk I/O & Space Usage ==="
# Requires sysstat: sudo apt install sysstat
iostat -x 2 3
df -h

# Generating CPU load manually:
# yes > /dev/null &
# top
# kill %1
