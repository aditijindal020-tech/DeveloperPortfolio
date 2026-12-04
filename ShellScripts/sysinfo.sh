#!/bin/bash

# Author: Aditi Jindal

echo "=========================================="
echo "       SYSTEM INFORMATION REPORT"
echo "=========================================="

echo "Name: Aditi Jindal"
echo "Roll Number: 2601730004"
echo "Date: $(date)"

echo
echo "---------- CPU INFORMATION ----------"
echo "CPU Model: $(lscpu | grep "Model name" | cut -d: -f2 | xargs)"
echo "CPU Cores: $(lscpu | grep "^CPU(s):" | awk '{print $2}')"

echo
echo "---------- MEMORY INFORMATION ----------"
free -h | awk '/^Mem:/ {
    printf "Total Memory: %s\nUsed Memory: %s\n", $2, $3
}'

echo
echo "---------- TOP 3 CPU PROCESSES ----------"
ps aux --sort=-%cpu | head -4

echo
echo "=========================================="
echo "Report generated successfully."
echo "=========================================="
