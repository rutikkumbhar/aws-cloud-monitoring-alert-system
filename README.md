# AWS Cloud Monitoring & Alert System

> **Status: Work in progress.** This is a learning project. Sections will be
> added only after each part has been built and tested.

## Overview

A beginner-friendly project to learn how a cloud engineer monitors a Linux
server on AWS and gets alerted when something goes wrong.

## Planned AWS services and tools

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
- [ ] Testing and documentation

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

## Documentation

- [Security setup](docs/security.md)
- [Troubleshooting notes](docs/troubleshooting.md)
- [Architecture](architecture/architecture.md)
- [Cleanup guide](docs/cleanup.md)

## Future improvements

- Install the CloudWatch Agent to publish memory and disk metrics and create
  alarms on them.
- Collect system logs in CloudWatch Logs.
- Create a least-privilege IAM role for the agent.
- Use `top -bn2` for a more accurate CPU reading in the script.