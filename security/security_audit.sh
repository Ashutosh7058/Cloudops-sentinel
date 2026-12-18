#!/bin/bash

# CloudOps Sentinel - Advanced Linux Security Audit

REPORT="/home/ashutosh/cloudops-sentinel/reports/security_audit_$(date +%F_%H-%M-%S).txt"

echo "========================================" | tee "$REPORT"
echo "       CLOUDOPS SENTINEL" | tee -a "$REPORT"
echo "       SECURITY AUDIT REPORT" | tee -a "$REPORT"
echo "========================================" | tee -a "$REPORT"

echo "Hostname: $(hostname)" | tee -a "$REPORT"
echo "Date: $(date)" | tee -a "$REPORT"

echo "" | tee -a "$REPORT"

# 1. SSH Service Check
echo "---------- SSH SERVICE ----------" | tee -a "$REPORT"

if systemctl is-active --quiet sshd; then
    echo "STATUS: SSH service is running" | tee -a "$REPORT"
else
    echo "WARNING: SSH service is not running" | tee -a "$REPORT"
fi

echo "" | tee -a "$REPORT"

# 2. Firewall Check
echo "---------- FIREWALL STATUS ----------" | tee -a "$REPORT"

if systemctl is-active --quiet firewalld; then
    echo "STATUS: Firewall is active" | tee -a "$REPORT"
    firewall-cmd --get-active-zones | tee -a "$REPORT"
else
    echo "WARNING: Firewall is inactive" | tee -a "$REPORT"
fi

echo "" | tee -a "$REPORT"

# 3. SELinux Check
echo "---------- SELINUX STATUS ----------" | tee -a "$REPORT"

SELINUX_STATUS=$(getenforce)

echo "SELinux Mode: $SELINUX_STATUS" | tee -a "$REPORT"

if [ "$SELINUX_STATUS" = "Enforcing" ]; then
    echo "STATUS: SELinux protection enabled" | tee -a "$REPORT"
else
    echo "WARNING: SELinux is not enforcing" | tee -a "$REPORT"
fi

echo "" | tee -a "$REPORT"

# 4. Failed System Services
echo "---------- FAILED SERVICES ----------" | tee -a "$REPORT"
FAILED_SERVICES=$(systemctl --failed --no-legend | grep -v '^$' || true)


if [ -z "$FAILED_SERVICES" ]; then
    echo "STATUS: No failed system services" | tee -a "$REPORT"
else
    echo "WARNING: Failed services detected" | tee -a "$REPORT"
    echo "$FAILED_SERVICES" | tee -a "$REPORT"
fi

echo "" | tee -a "$REPORT"

# 5. Failed SSH Login Attempts
echo "---------- FAILED LOGIN ATTEMPTS ----------" | tee -a "$REPORT"

FAILED_LOGINS=$(grep -c "Failed password" /var/log/secure)
LOG_CHECK_STATUS=$?

if [ "$LOG_CHECK_STATUS" -eq 0 ] || [ "$LOG_CHECK_STATUS" -eq 1 ]; then
    echo "Failed login attempts: $FAILED_LOGINS" | tee -a "$REPORT"
else
    echo "WARNING: Unable to read security logs" | tee -a "$REPORT"
fi

echo "" | tee -a "$REPORT"

echo "========================================" | tee -a "$REPORT"
echo "SECURITY AUDIT COMPLETED" | tee -a "$REPORT"
echo "Report saved at: $REPORT"
echo "========================================" | tee -a "$REPORT"
