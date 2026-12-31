# CloudOps Sentinel – System Architecture

## 1. Project Overview

CloudOps Sentinel is a Linux infrastructure monitoring and security auditing platform designed to monitor server health, identify potential security risks, detect service failures, and generate automated alerts.

## 2. Technology Stack

- Operating System: Red Hat Enterprise Linux 9.8
- Metrics Collection: Prometheus Node Exporter
- Monitoring: Prometheus
- Visualization: Grafana
- Alert Management: Alertmanager
- Notifications: Gmail SMTP
- Automation: Bash Scripting, Cron and systemd timers
- Version Control: Git and GitHub

## 3. System Architecture

### Monitoring Workflow

1. Node Exporter collects Linux system metrics.
2. Prometheus periodically scrapes metrics from Node Exporter.
3. Prometheus evaluates configured alert rules.
4. Alertmanager receives and manages triggered alerts.
5. Gmail SMTP delivers email notifications.
6. Grafana visualizes infrastructure metrics through dashboards.

## 4. Monitoring Components

### Node Exporter
Collects CPU, memory, filesystem, network and system-level metrics.

### Prometheus
Collects and stores metrics and evaluates monitoring alert rules.

### Grafana
Provides a visual monitoring dashboard displaying CPU, memory, disk, network traffic, uptime and service health.

### Alertmanager
Receives alerts from Prometheus and manages notification delivery.

### Gmail Notifications
Sends email notifications when configured infrastructure alert conditions are triggered.

## 5. Security Monitoring

The platform performs automated checks for:

- SSH service availability.
- Firewall status.
- SELinux enforcement mode.
- Failed systemd services.
- Failed SSH login attempts.

## 6. Automated Monitoring

- System health monitoring runs every five minutes through Cron.
- Security auditing runs daily through a systemd timer.
- Health reports are saved in the reports directory.

## 7. Alert Rules

The platform currently includes five permanent alert rules:

1. HighCPUUsage
2. HighMemoryUsage
3. HighDiskUsage
4. NodeExporterDown
5. PrometheusDown

## 8. Email Notification Workflow

Prometheus detects an alert condition and forwards the alert to Alertmanager.

Alertmanager processes the notification and sends an email through Gmail SMTP.

The email notification integration has been successfully tested.

## 9. Project Objective

The objective of CloudOps Sentinel is to demonstrate practical Linux administration, infrastructure monitoring, security auditing, service management, automation and incident notification capabilities.
