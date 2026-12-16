# Linux Server Health Monitoring System

## Project Overview
A Linux system administration project developed using Bash scripting and Cron automation to monitor system health and generate regular health reports.

## Features
- CPU usage monitoring with an 80% warning threshold.
- RAM usage monitoring with an 80% warning threshold.
- Disk usage monitoring with an 80% warning threshold.
- Top 5 CPU-consuming processes.
- System hostname and uptime monitoring.
- Automatic health report generation.
- Daily scheduled execution using Cron.
- Health reports stored in the logs directory.

## Technologies Used
- Ubuntu Linux (WSL2)
- Bash Shell Scripting
- Cron
- Linux Commands: `top`, `df`, `free`, `ps`, `uptime`, `awk`

## Project Structure

```text
linux-admin-project/
├── monitor.sh
├── logs/
│   ├── application.log
│   └── health-report-YYYY-MM-DD.txt
├── backups/
│   └── application.log
└── company/
    ├── backups/
    ├── documents/
    ├── logs/
    └── scripts/
```

## How to Run

Clone the repository:

```bash
git clone YOUR_GITHUB_REPOSITORY_URL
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

## Output

The script generates daily health reports in the `logs/` directory.

Example:

`logs/health-report-2026-12-16.txt`

Reports include CPU, RAM, disk usage, top processes and system uptime.

## Learning Outcomes

- Linux system administration.
- Bash scripting and automation.
- Cron job scheduling.
- System resource monitoring.
- Log and report management.
- Linux troubleshooting.

## Author

Samvida S

**Project:** Linux Server Health Monitoring System
