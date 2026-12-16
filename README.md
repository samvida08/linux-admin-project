# Linux Server Health Monitoring System

## Project Overview
A Linux system administration project developed using Bash scripting and Cron automation to monitor system health, identify resource usage, and generate health reports automatically.

## Features
- CPU usage monitoring.
- RAM usage monitoring with an 80% warning threshold.
- Disk usage monitoring with an 80% warning threshold.
- Top 5 CPU-consuming processes.
- System hostname and uptime monitoring.
- Automatic health report generation.
- Daily scheduled execution using Cron.
- Health report storage and log management.

## Technologies Used
- Ubuntu Linux (WSL2)
- Bash Shell Scripting
- Cron
- Linux Commands: `top`, `df`, `free`, `ps`, `uptime`, `awk`
- Git and GitHub

## Project Structure

```text
linux-admin-project/
├── monitor.sh
├── README.md
├── screenshots/
│   ├── 01-monitoring-output.png
│   ├── 02-health-report.png
│   └── 03-system-information.png
├── reports/
│   └── sample-health-report.txt
├── company/
│   └── documents/
│       └── company-info.txt
└── logs/                 (local runtime logs)
```

## Screenshots

### 1. Monitoring Output
![Monitoring Output](screenshots/01-monitoring-output.png)

### 2. Generated Health Report
![Health Report](screenshots/02-health-report.png)

### 3. Linux System Information
![System Information](screenshots/03-system-information.png)

## How to Run

Clone the repository:

```bash
git clone https://github.com/samvida08/linux-admin-project.git
```

Navigate into the project:

```bash
cd linux-admin-project
```

Give execution permission:

```bash
chmod +x monitor.sh
```

Run the monitoring script:

```bash
./monitor.sh
```

## Cron Automation

The monitoring script is scheduled to run daily at 9:00 AM.

Cron configuration:

```bash
0 9 * * * cd /home/samvi/linux-admin-project && /bin/bash monitor.sh
```

Check scheduled jobs:

```bash
crontab -l
```

## Sample Health Report

A sample generated report is available here:

[View Sample Health Report](reports/sample-health-report.txt)

The report includes disk usage alerts, memory statistics, top CPU-consuming processes, and system uptime.

## Learning Outcomes

- Linux system administration.
- Bash scripting and automation.
- Cron job scheduling.
- System resource monitoring.
- Log and report management.
- Linux troubleshooting.
- Git and GitHub version control.

## Author

Samvida S

**Project:** Linux Server Health Monitoring System
