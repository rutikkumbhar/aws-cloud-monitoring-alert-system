# Architecture

```mermaid
flowchart LR
    A[Bash script<br/>system_monitor.sh] -->|runs on| B[EC2 instance<br/>Amazon Linux 2023]
    B -->|default metrics<br/>CPU, status checks| C[CloudWatch metrics]
    C --> D[CloudWatch alarm<br/>CPU >= 70%, 5 min]
    D -->|In alarm| E[SNS topic]
    E --> F[Email]
```

The script checks CPU, memory, disk and uptime directly on the instance.
Memory and disk usage are not sent to CloudWatch (the CloudWatch Agent was not
implemented).