#!/bin/bash

# DevOps Monitor Script

PROJECT_DIR="/opt/devops-monitor"
LOG_DIR="$PROJECT_DIR/logs"
LOG_FILE="$LOG_DIR/monitor.log"

mkdir -p "$LOG_DIR"

TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')

echo "===================================" | tee -a "$LOG_FILE"
echo "Monitoring Report: $TIMESTAMP" | tee -a "$LOG_FILE"

# CPU Usage
CPU_USAGE=$(top -bn1 | awk '/Cpu\(s\)/ {print 100 - $8; exit}')
echo "CPU Usage: ${CPU_USAGE}%" | tee -a "$LOG_FILE"

# Memory Usage
MEMORY_USAGE=$(free | awk '/Mem:/ {printf "%.2f", ($3/$2)*100}')
echo "Memory Usage: ${MEMORY_USAGE}%" | tee -a "$LOG_FILE"

# Disk Usage
DISK_USAGE=$(df -h / | awk 'NR==2 {print $5}' | tr -d '%')
echo "Disk Usage: ${DISK_USAGE}%" | tee -a "$LOG_FILE"

# Threshold Warnings
if awk "BEGIN {exit !($CPU_USAGE > 80)}"; then
    echo "WARNING: High CPU usage!" | tee -a "$LOG_FILE"
fi

if awk "BEGIN {exit !($MEMORY_USAGE > 80)}"; then
    echo "WARNING: High Memory usage!" | tee -a "$LOG_FILE"
fi

if [ "$DISK_USAGE" -gt 80 ]; then
    echo "WARNING: High Disk usage!" | tee -a "$LOG_FILE"
fi

# Application Health Check
HTTP_STATUS=$(curl -s -o /dev/null -w "%{http_code}" http://127.0.0.1/health)
echo "HTTP Response Code: $HTTP_STATUS" | tee -a "$LOG_FILE"
if curl -fsS http://127.0.0.1/health > /dev/null; then
    echo "Application Health: HEALTHY" | tee -a "$LOG_FILE"
else
    echo "WARNING: Application is DOWN!" | tee -a "$LOG_FILE"
fi

echo "Monitoring completed." | tee -a "$LOG_FILE"
echo "===================================" | tee -a "$LOG_FILE"
