# AWS Cloud Monitoring & Alert System

> **Status:** Completed beginner version. See Future improvements for planned extensions.

## Overview

A beginner-friendly project to learn how a cloud engineer monitors a Linux
server on AWS and gets alerted when something goes wrong.

## AWS services and tools used

- Amazon EC2 (Linux server to monitor)
- Amazon CloudWatch (metrics, alarms, logs)
- Amazon SNS (email notifications)
- AWS IAM (least-privilege permissions)
- Bash scripting
- Git and GitHub

## Current progress

- [x] GitHub repository created
- [x] Billing safeguards and IAM review
- [x] Linux monitoring script
- [x] CloudWatch alarms
- [x] SNS email notifications
- [x] Testing and documentation

## Monitoring script

`scripts/system_monitor.sh` checks CPU, memory and disk usage and uptime on a
Linux EC2 instance and prints OK or WARNING against an 80% threshold.

### Testing

- Normal run on Amazon Linux 2023 (t3.micro): all checks reported OK.
- The WARNING path for CPU, memory and disk was tested using a temporary copy
  of the script with the threshold lowered.
- The script was not tested under a real 80% memory or disk load.

### Known limitation

CPU usage is read from a single `top -bn1` sample, which may not reflect
current usage accurately. Using `top -bn2` is a planned improvement.

![Normal run](screenshots/01-system-monitor-output.png)
![Warning test](screenshots/02-warning-test.png)


## CloudWatch alarm and email alert

- Alarm: `monitoring-lab-high-cpu` (EC2 CPUUtilization, Average, 5-minute
  period, threshold >= 70%).
- Notification: Amazon SNS topic with a confirmed email subscription.
- Tested by running two CPU-intensive loops on the instance. The alarm moved
  to In alarm, an email was received, and the alarm returned to OK after the
  load ended.
- Issue found during testing: the first alarm did not send an email because
  the SNS topic had no confirmed subscription. Creating and confirming an
  email subscription fixed it.

![Alarm OK](screenshots/03-cloudwatch-alarm-ok.png)
![Alarm history](screenshots/04-alarm-history.png)
![Alert email](screenshots/05-alert-email.png)
![CPU warning](screenshots/06-cpu-warning.png)

## Memory and disk metrics (CloudWatch Agent)

- Installed the CloudWatch Agent on the instance with a minimal config that
  publishes `mem_used_percent` and `disk_used_percent` every 60 seconds.
- Attached an IAM role with only `CloudWatchAgentServerPolicy` to the instance
  (no access keys on the server).
- Alarm: `monitoring-lab-high-memory` (Average, 1-minute period, >= 70%),
  notifying the same SNS topic.
- Tested by allocating about 480 MB of memory for 5 minutes on the t3.micro
  instance: memory reached about 73%, the alarm moved to In alarm, an email
  was received, and the alarm returned to OK after the load ended.

![CloudWatch Agent metrics](screenshots/07-cwagent-memory-disk-metrics.png)
![Memory alarm in alarm](screenshots/08-memory-alarm-in-alarm.png)
![Memory alert email](screenshots/09-memory-alert-email.png)
![Memory alarm back to OK](screenshots/10-memory-alarm-back-to-ok.png)

## Documentation

- [Security setup](docs/security.md)
- [Troubleshooting notes](docs/troubleshooting.md)
- [Architecture](architecture/architecture.md)
- [Cleanup guide](docs/cleanup.md)

## Future improvements

- Collect system logs in CloudWatch Logs.
- Use `top -bn2` for a more accurate CPU reading in the script.