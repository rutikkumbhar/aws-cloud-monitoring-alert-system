# Architecture

# Architecture

```mermaid
flowchart LR
    S[Bash script<br/>system_monitor.sh] -->|runs on| E[EC2 instance<br/>Amazon Linux 2023]
    E -->|default metrics<br/>CPU, status checks| M[CloudWatch metrics]
    E -->|CloudWatch Agent<br/>memory, disk| M
    R[IAM role<br/>CloudWatchAgentServerPolicy] -.->|permissions| E
    M --> A1[Alarm: CPU >= 70%]
    M --> A2[Alarm: memory >= 70%]
    A1 -->|In alarm| N[SNS topic]
    A2 -->|In alarm| N
    N --> Mail[Email]
```

The script checks CPU, memory, disk and uptime directly on the instance.
CPU comes from default EC2 metrics; memory and disk are published by the
CloudWatch Agent. Both alarms notify the same SNS topic.