
#!/bin/bash

# System Monitoring and Alerting Script

# Set thresholds
DISK_THRESHOLD=80
MEMORY_THRESHOLD=80

# Create log directory
mkdir -p logs

LOG_FILE="logs/system_monitor.log"

# Function to display and log alerts
log_message() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') - $1" | tee -a "$LOG_FILE"
}

echo "======================================"
echo "     SYSTEM MONITORING DASHBOARD"
echo "======================================"

# Disk Usage Monitoring
echo ""
echo "Checking Disk Usage..."

DISK_USAGE=$(df / | awk 'NR==2 {print $5}' | tr -d '%')

echo "Disk Usage: ${DISK_USAGE}%"

if [ "$DISK_USAGE" -ge "$DISK_THRESHOLD" ]; then
    log_message "WARNING: Disk usage is HIGH!"
else
    echo "Disk usage is NORMAL."
fi

# Memory Usage Monitoring
echo ""
echo "Checking Memory Usage..."

MEMORY_USAGE=$(free | awk '/Mem:/ {printf "%.0f", $3/$2 * 100}')

echo "Memory Usage: ${MEMORY_USAGE}%"

if [ "$MEMORY_USAGE" -ge "$MEMORY_THRESHOLD" ]; then
    log_message "WARNING: Memory usage is HIGH!"
else
    echo "Memory usage is NORMAL."
fi

# Top CPU-consuming Processes
echo ""
echo "Top 5 CPU-consuming Processes:"

ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -n 6

# Monitoring Completed
echo ""
echo "======================================"
echo "    MONITORING COMPLETED"
echo "======================================"

log_message "System monitoring completed."

