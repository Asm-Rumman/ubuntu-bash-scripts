#!/usr/bin/env bash
# Print a quick system summary: OS, uptime, CPU load, memory, disk and top processes.
# Usage: ./sysinfo.sh
set -u

echo "=== System information ($(date '+%Y-%m-%d %H:%M')) ==="
echo "Host:    $(hostname)"
if [ -r /etc/os-release ]; then
  # shellcheck disable=SC1091
  . /etc/os-release
  echo "OS:      ${PRETTY_NAME:-unknown}"
fi
echo "Kernel:  $(uname -r)"
echo "Uptime:  $(uptime -p 2>/dev/null || uptime)"
echo "Load:    $(cut -d' ' -f1-3 /proc/loadavg)"
echo
echo "--- Memory ---"
free -h | awk 'NR==1 || /^Mem/'
echo
echo "--- Disk usage (real filesystems) ---"
df -h -x tmpfs -x devtmpfs -x squashfs -x overlay 2>/dev/null | awk 'NR==1 || $NF ~ /^\//'
echo
echo "--- Top 5 processes by memory ---"
ps -eo pid,comm,%mem,%cpu --sort=-%mem | head -n 6
