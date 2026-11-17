#!/bin/bash
# system_monitor.sh - Basic Linux health check
# Checks: uptime, CPU usage, memory usage, disk usage

CPU_THRESHOLD=80
MEM_THRESHOLD=80
DISK_THRESHOLD=80

echo "===== System Health Report ====="
echo "Time: $(date '+%Y-%m-%d %H:%M:%S')"
echo "Uptime: $(uptime -p)"

CPU_IDLE=$(top -bn1 | awk '/Cpu\(s\)/ {print $8}')
CPU_USED=$(awk -v idle="$CPU_IDLE" 'BEGIN {printf "%.0f", 100 - idle}')
MEM_USED=$(free | awk '/Mem:/ {printf "%.0f", ($3/$2)*100}')
DISK_USED=$(df / | awk 'NR==2 {gsub("%",""); print $5}')

check() {
  local name=$1 value=$2 limit=$3
  if [ "$value" -ge "$limit" ]; then
    echo "WARNING: $name usage is ${value}% (threshold ${limit}%)"
  else
    echo "OK: $name usage is ${value}%"
  fi
}

check "CPU" "$CPU_USED" "$CPU_THRESHOLD"
check "Memory" "$MEM_USED" "$MEM_THRESHOLD"
check "Disk" "$DISK_USED" "$DISK_THRESHOLD"
echo "================================"
