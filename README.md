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
- [ ] CloudWatch alarms
- [ ] SNS email notifications
- [ ] Testing and documentation

## Monitoring script

`scripts/system_monitor.sh` checks CPU, memory and disk usage and uptime on a
Linux EC2 instance and prints OK or WARNING against an 80% threshold.

Tested on Amazon Linux 2023 (t3.micro): normal run and a WARNING run with
temporarily lowered thresholds for memory and disk. The CPU warning path has
not been tested yet.

![Normal run](screenshots/01-system-monitor-output.png)
![Warning test](screenshots/02-warning-test.png)