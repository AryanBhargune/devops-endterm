#!/bin/bash

# DevOps Server Monitoring Script

LOG_FILE="/var/log/devops-app/monitor.log"
HEALTH_URL="http://127.0.0.1/health"

DISK_THRESHOLD=80
MEMORY_THRESHOLD=80
CPU_THRESHOLD=80

TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')

mkdir -p "$(dirname "$LOG_FILE")"

log_message() {
    echo "[$TIMESTAMP] $1" | tee -a "$LOG_FILE"
}

log_message "========== MONITORING STARTED =========="

# Disk monitoring
DISK_USAGE=$(df -P / | awk 'NR==2 {gsub("%",""); print $5}')

log_message "Disk Usage: ${DISK_USAGE}%"

if [ "$DISK_USAGE" -ge "$DISK_THRESHOLD" ]; then
    log_message "WARNING: Disk usage exceeded threshold!"
fi

# Memory monitoring
MEMORY_USAGE=$(free | awk '/Mem:/ {printf "%.0f", $3/$2 * 100}')

log_message "Memory Usage: ${MEMORY_USAGE}%"

if [ "$MEMORY_USAGE" -ge "$MEMORY_THRESHOLD" ]; then
    log_message "WARNING: Memory usage exceeded threshold!"
fi

# CPU monitoring
CPU_IDLE=$(top -bn1 | awk '/Cpu\(s\)/ {print $8}' | cut -d. -f1)

if [ -z "$CPU_IDLE" ]; then
    CPU_IDLE=$(top -bn1 | awk '/%Cpu/ {print $8}' | cut -d. -f1)
fi

CPU_USAGE=$((100 - CPU_IDLE))

log_message "CPU Usage: ${CPU_USAGE}%"

if [ "$CPU_USAGE" -ge "$CPU_THRESHOLD" ]; then
    log_message "WARNING: CPU usage exceeded threshold!"
fi

# Application health monitoring
HTTP_STATUS=$(curl -s -o /dev/null -w "%{http_code}" "$HEALTH_URL")

if [ "$HTTP_STATUS" = "200" ]; then
    log_message "Application Health: HEALTHY"
else
    log_message "WARNING: Application health check FAILED (HTTP $HTTP_STATUS)"
fi

log_message "========== MONITORING COMPLETED =========="
