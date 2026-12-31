# CloudOps Sentinel

### Linux Infrastructure Monitoring and Security Auditing Platform

CloudOps Sentinel is a Linux infrastructure monitoring and security auditing platform built on Red Hat Enterprise Linux 9.8. It monitors server health, identifies potential security risks, detects service failures and sends automated email alerts.

## Project Features

- Automated Linux system health monitoring.
- CPU, memory, disk and network monitoring.
- Security auditing for SSH, firewalld and SELinux.
- Failed service detection.
- Automated health reports.
- Scheduled monitoring using Cron and systemd timers.
- Real-time metrics monitoring with Prometheus.
- Infrastructure dashboard using Grafana.
- Alert management using Alertmanager.
- Gmail email notifications.

## Technology Stack

| Component | Technology |
|---|---|
| Operating System | RHEL 9.8 |
| Monitoring | Prometheus |
| Metrics Collection | Node Exporter |
| Visualization | Grafana |
| Alert Management | Alertmanager |
| Notifications | Gmail SMTP |
| Automation | Bash, Cron, systemd |
| Version Control | Git and GitHub |

## Monitoring Architecture

Node Exporter → Prometheus → Alertmanager → Gmail

Grafana provides visualisation of infrastructure metrics collected by Prometheus.

See [System Architecture](docs/architecture.md) for more details.

## Alert Rules

The project includes five monitoring rules:

1. High CPU Usage
2. High Memory Usage
3. High Disk Usage
4. Node Exporter Down
5. Prometheus Down

## Automated Operations

- System health reports generated every five minutes.
- Daily security audits through systemd timers.
- Automated email notifications when configured alert conditions are triggered.

## Project Structure

```text
cloudops-sentinel/
├── docs/
│   └── architecture.md
├── logs/
├── monitoring/
├── reports/
├── scripts/
├── security/
├── README.md
└── .gitignore
