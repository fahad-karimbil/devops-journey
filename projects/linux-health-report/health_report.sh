#!/bin/bash
echo "=== Linux Health Report ==="
echo "Date: $(date)"
echo "User: $(whoami)"
echo "Folder: $(pwd)"
echo
echo "--- uptime ---"
uptime
echo
echo " ---memmory ---"
free -h
echo
echo "--- Disk ---"
df -h /
echo
echo "--- Listening Ports ---"
ss -tuln | head
echo
echo "--- Website Check ---"
curl -I https://example.com
