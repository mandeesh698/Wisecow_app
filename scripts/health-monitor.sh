#!/bin/bash

CPU_THRESHOLD=80
MEM_THRESHOLD=80
DISK_THRESHOLD=80

cpu_usage=$(top -bn1 | grep "Cpu(s)" | awk '{print 100 - $8}')
mem_usage=$(free | grep Mem | awk '{print $3/$2 * 100.0}')
disk_usage=$(df / | tail -1 | awk '{print $5}' | sed 's/%//g')

echo "CPU Usage: $cpu_usage%"
echo "Memory Usage: $mem_usage%"
echo "Disk Usage: $disk_usage%"

if (( $(echo "$cpu_usage > $CPU_THRESHOLD" | bc -l) )); then
  echo "ALERT: CPU usage above threshold!"
fi

if (( $(echo "$mem_usage > $MEM_THRESHOLD" | bc -l) )); then
  echo "ALERT: Memory usage above threshold!"
fi

if (( disk_usage > DISK_THRESHOLD )); then
  echo "ALERT: Disk usage above threshold!"
fi
