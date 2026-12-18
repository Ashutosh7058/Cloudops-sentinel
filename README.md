# CloudOps Sentinel

## Intelligent Cloud Infrastructure Monitoring & Security Platform

### Project Overview
CloudOps Sentinel is a cloud operations monitoring and security platform designed to monitor Linux infrastructure, identify security risks, detect system failures, and generate alerts.

### Objectives
- Monitor Linux server health.
- Track CPU, memory and disk utilization.
- Identify infrastructure security risks.
- Detect system failures.
- Automate monitoring tasks.
- Generate incident reports.

### Technology Stack
- Red Hat Enterprise Linux 9
- AWS
- Python
- Bash Scripting
- Prometheus
- Grafana
- Docker
- Terraform
- Git and GitHub

### Project Structure
- docs: Project documentation
- scripts: Automation scripts
- monitoring: Monitoring configurations
- security: Security checks
- reports: Incident reports
- logs: Application logs

### Project Status
- Phase 1: Environment Setup and Git Initialization - Completed.
- Phase 2: Linux Monitoring and Security Automation - Completed.
- Phase 3: Prometheus and Grafana Integration - Planned.

## Automation

### System Health Monitoring
- Automated execution every 5 minutes using Cron.
- Monitors CPU, RAM, and disk utilization.
- Generates timestamped system health reports.
- Stores execution logs in the logs directory.

### Security Auditing
- Automated daily security audits using systemd timers.
- Checks SSH service status.
- Monitors firewall status.
- Verifies SELinux enforcement.
- Detects failed system services.
- Counts failed SSH password attempts.
- Generates timestamped security audit reports.

### Automation Services
- Cron: System health monitoring.
- systemd service: Security audit execution.
- systemd timer: Daily security audit scheduling.
