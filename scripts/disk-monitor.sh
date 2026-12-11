
#!/bin/bash

# Disk Monitoring Configuration
THRESHOLD=${THRESHOLD:-80}
LOG_FILE="$HOME/disk-monitor/logs/disk-monitor.log"

# Get disk usage of root filesystem
DISK_USAGE=$(df -P / | awk 'NR==2 {gsub("%","",$5); print $5}')

# Get current date and time
DATE=$(date '+%Y-%m-%d %H:%M:%S')

# Check if disk usage was retrieved successfully
if ! [[ "$DISK_USAGE" =~ ^[0-9]+$ ]]; then
    echo "[$DATE] ERROR: Unable to retrieve disk usage." >> "$LOG_FILE"
    exit 1
fi

# Compare disk usage against threshold
if [ "$DISK_USAGE" -ge "$THRESHOLD" ]; then
    echo "[$DATE] WARNING: Disk usage is ${DISK_USAGE}%. Threshold is ${THRESHOLD}%." >> "$LOG_FILE"
else
    echo "[$DATE] OK: Disk usage is ${DISK_USAGE}%. Server health is normal." >> "$LOG_FILE"
fi
