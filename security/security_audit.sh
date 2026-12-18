#!/bin/bash

# CloudOps Sentinel - Linux Security Audit

REPORT="$HOME/cloudops-sentinel/reports/security_audit_$(date +%F_%H-%M-%S).txt"

echo "========================================" | tee "$REPORT"
echo "       CLOUDOPS SENTINEL" | tee -a "$REPORT"
echo "       SECURITY AUDIT REPORT" | tee -a "$REPORT"
echo "========================================" | tee -a "$REPORT"

echo "" | tee -a "$REPORT"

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

# 4. Failed Login Attempts
echo "---------- FAILED LOGIN ATTEMPTS ----------" | tee -a "$REPORT"

if [ -r /var/log/secure ]; then
    FAILED_LOGINS=$(grep -c "Failed password" /var/log/secure)
    echo "Failed login attempts: $FAILED_LOGINS" | tee -a "$REPORT"
else
    echo "INFO: /var/log/secure is not readable; run with sudo for this check" | tee -a "$REPORT"
fi

echo "" | tee -a "$REPORT"

# 5. Running Services
echo "---------- RUNNING SERVICES ----------" | tee -a "$REPORT"

systemctl list-units --type=service --state=running --no-legend | tee -a "$REPORT"

echo "" | tee -a "$REPORT"

echo "========================================" | tee -a "$REPORT"
echo "SECURITY AUDIT COMPLETED" | tee -a "$REPORT"
echo "Report saved at: $REPORT"
echo "========================================"
