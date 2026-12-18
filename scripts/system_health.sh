#!/bin/bash

# CloudOps Sentinel - Intelligent System Health Monitor

REPORT="$HOME/cloudops-sentinel/reports/system_health_$(date +%F_%H-%M-%S).txt"

CPU_THRESHOLD=80
RAM_THRESHOLD=80
DISK_THRESHOLD=80

echo "========================================" | tee "$REPORT"
echo "       CLOUDOPS SENTINEL" | tee -a "$REPORT"
echo "       SYSTEM HEALTH REPORT" | tee -a "$REPORT"
echo "========================================" | tee -a "$REPORT"

echo "" | tee -a "$REPORT"

echo "Hostname: $(hostname)" | tee -a "$REPORT"
echo "Operating System: $(cat /etc/redhat-release)" | tee -a "$REPORT"
echo "Date: $(date)" | tee -a "$REPORT"

echo "" | tee -a "$REPORT"

# CPU Monitoring
echo "---------- CPU MONITORING ----------" | tee -a "$REPORT"

CPU_IDLE=$(mpstat 1 5 | awk '/Average:/ && $2=="all" {print $NF}')
CPU_USAGE=$(awk -v idle="$CPU_IDLE" 'BEGIN {printf "%.2f", 100-idle}')

echo "CPU Usage: ${CPU_USAGE}%" | tee -a "$REPORT"

if awk -v usage="$CPU_USAGE" -v threshold="$CPU_THRESHOLD" 'BEGIN {exit !(usage > threshold)}'
then
    echo "WARNING: HIGH CPU UTILIZATION!" | tee -a "$REPORT"
else
    echo "STATUS: CPU HEALTHY" | tee -a "$REPORT"
fi

echo "" | tee -a "$REPORT"

# RAM Monitoring
echo "---------- MEMORY MONITORING ----------" | tee -a "$REPORT"

RAM_USAGE=$(free | awk '/Mem:/ {printf "%.2f", ($2-$7)/$2*100}')

echo "RAM Usage: ${RAM_USAGE}%" | tee -a "$REPORT"

if awk -v usage="$RAM_USAGE" -v threshold="$RAM_THRESHOLD" 'BEGIN {exit !(usage > threshold)}'
then
    echo "WARNING: HIGH MEMORY UTILIZATION!" | tee -a "$REPORT"
else
    echo "STATUS: MEMORY HEALTHY" | tee -a "$REPORT"
fi

echo "" | tee -a "$REPORT"

# Disk Monitoring
echo "---------- DISK MONITORING ----------" | tee -a "$REPORT"

DISK_USAGE=$(df -P / | awk 'NR==2 {gsub("%","",$5); print $5}')

echo "Disk Usage: ${DISK_USAGE}%" | tee -a "$REPORT"

if [ "$DISK_USAGE" -gt "$DISK_THRESHOLD" ]
then
    echo "WARNING: HIGH DISK UTILIZATION!" | tee -a "$REPORT"
else
    echo "STATUS: DISK HEALTHY" | tee -a "$REPORT"
fi

echo "" | tee -a "$REPORT"

# Final Status
echo "========================================" | tee -a "$REPORT"
echo "SYSTEM HEALTH CHECK COMPLETED" | tee -a "$REPORT"
echo "Report saved at: $REPORT"
echo "========================================" | tee -a "$REPORT"
