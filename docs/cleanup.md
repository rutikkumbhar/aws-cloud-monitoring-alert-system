# Cleanup Guide

Resources created for this project (all in Asia Pacific (Sydney)). Delete them
when the project is finished to avoid ongoing charges.

**Before deleting:** make sure the code and screenshots are pushed to GitHub.
Termination cannot be undone.

## Resources

| Resource | Name |
|---|---|
| EC2 instance | monitoring-lab-server |
| Security group | monitoring-lab-sg |
| Key pair | monitoring-lab-key |
| CloudWatch alarm | monitoring-lab-high-cpu |
| SNS topic and subscription | monitoring-lab-alerts |
| Budget (optional to keep) | monthly-cost-alert |

## Steps

1. **EC2 > Instances:** select `monitoring-lab-server` (check the name
   carefully) > Instance state > Terminate. The root volume is deleted with it.
2. **CloudWatch > Alarms:** select `monitoring-lab-high-cpu` > Actions > Delete.
3. **SNS > Topics:** delete `monitoring-lab-alerts` (its subscription is
   removed with it).
4. **EC2 > Security Groups:** delete `monitoring-lab-sg` after the instance is
   terminated.
5. **EC2 > Key Pairs:** delete `monitoring-lab-key`, and delete the local
   `.pem` file.
6. Keep the budget alert, it is useful for the whole account.

## Verify

- EC2 shows the instance as Terminated and no volumes remain for it.
- Check Billing > Bills a day later for unexpected charges.