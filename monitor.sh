
#!/bin/bash

# Create logs directory if missing
mkdir -p logs

# Generate daily report filename
REPORT="logs/health-report-$(date +%Y-%m-%d).txt"

# Save and display monitoring report
{
echo "================================"
echo " Linux Server Monitoring Report"
echo "================================"

echo ""
echo "Date and Time:"
date

echo ""
echo "Hostname:"
hostname

# CPU Monitoring
echo ""
echo "CPU Usage:"
top -bn1 | grep "Cpu(s)"

CPU_IDLE=$(top -bn1 | grep "Cpu(s)" | awk '{print $8}' | cut -d'.' -f1)
CPU_USAGE=$((100 - CPU_IDLE))

echo "CPU Usage Percentage: $CPU_USAGE%"

if [ "$CPU_USAGE" -gt 80 ]; then
    echo "WARNING: High CPU Usage!"
else
    echo "HEALTHY: CPU Usage Normal."
fi

# Disk Monitoring
echo ""
echo "Disk Usage:"
df -h

echo ""
echo "Disk Usage Alerts:"

df -P | awk 'NR>1 {
    usage=$5
    gsub("%","",usage)

    if (usage > 80) {
        print "WARNING: High disk usage on " $6 ": " usage "%"
    }
    else {
        print "HEALTHY: " $6 " usage is " usage "%"
    }
}'

# RAM Monitoring
echo ""
echo "Memory Usage:"
free -h

RAM_USAGE=$(free | awk '/Mem:/ {printf "%.0f", $3/$2*100}')

echo "RAM Usage Percentage: $RAM_USAGE%"

if [ "$RAM_USAGE" -gt 80 ]; then
    echo "WARNING: High RAM Usage!"
else
    echo "HEALTHY: RAM Usage Normal."
fi

# Top Processes
echo ""
echo "Top 5 CPU-consuming Processes:"
ps aux --sort=-%cpu | head -n 6

# System Uptime
echo ""
echo "System Uptime:"
uptime

echo ""
echo "Monitoring completed successfully!"

} | tee "$REPORT"

echo ""
echo "Report saved successfully: $REPORT"

