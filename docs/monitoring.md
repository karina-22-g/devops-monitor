# Monitoring and Health Checks

## Purpose
The monitoring script checks the health and basic resource usage of the DevOps Monitor application.

## Metrics Monitored
- CPU usage
- Memory usage
- Disk usage
- Application health through the `/health` endpoint

## Health Check
The script sends a request to:

`http://127.0.0.1/health`

It records whether the application is healthy.

## Resource Thresholds
Warnings are generated when disk, memory or CPU usage exceeds the configured threshold in the script.

## Log File
Monitoring results are recorded in:

`/opt/devops-monitor/logs/monitor.log`

## Execution
Run the monitoring script using:

`sudo /home/karina/devops-endterm/scripts/monitor.sh`
