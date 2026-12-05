
#!/bin/bash

# Author: Ansh Dharwal
# Purpose: Generate system information report

echo "======================================"
echo "       SYSTEM INFORMATION REPORT"
echo "======================================"
echo "Name: Ansh Dharwal"
echo "Roll Number: 2601010069"
echo "Date: $(date)"
echo

echo "CPU INFORMATION"
lscpu | grep -E 'Model name|CPU\(s\):' | head -2

echo
echo "MEMORY INFORMATION"
free -h

echo
echo "TOP 3 PROCESSES BY CPU USAGE"
ps aux --sort=-%cpu | head -4

echo
echo "Report generated successfully."
echo "======================================"
