# Troubleshooting Notes

Problems I actually ran into while building this project, and how I solved them.

## 1. Alarm went to ALARM state but no email arrived

- **Symptom:** The CloudWatch alarm moved to In alarm under CPU load, but no
  email was received.
- **Investigation:** Checked the SNS topic's Subscriptions tab and found no
  subscription attached to the topic.
- **Cause:** The topic existed but had no email endpoint, so SNS had nowhere to
  deliver the notification.
- **Fix:** Created an Email subscription, confirmed it using the link in the
  confirmation email, and checked that the alarm's In alarm action pointed to
  the topic. After re-running the CPU load test, the alarm email arrived.
- **Lesson:** An alarm firing does not prove notifications work. Test the full
  path.

## 2. Invalid CIDR error in the security group

- **Symptom:** Adding the SSH source IP in the security group gave a CIDR error.
- **Cause:** The IP was not in CIDR format.
- **Fix:** Used the "My IP" option, which fills in the address with /32 (a single
  address).

## 3. SSH session reset during the CPU load test

- **Symptom:** The SSH connection dropped while load loops were running.
- **Finding:** CPU still showed 0% idle in `top` after reconnecting, so the
  loops kept running on the server.
- **Fix:** Used `nohup` with `timeout` so the load runs independently of the
  SSH session and stops automatically.
- **Note:** Checking the alarm and email does not need an SSH session.