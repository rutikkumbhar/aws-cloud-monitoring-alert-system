# Security Setup

This document records the security steps I actually completed on my AWS account
before building the monitoring project.

## Completed

- Root user protected with multi-factor authentication (MFA).
- A separate IAM user was created for daily work, with MFA enabled.
- No access keys were created. Console login only.
- A monthly cost budget with an email alert was created.
- Created an IAM role with only CloudWatchAgentServerPolicy for the CloudWatch Agent (attached to the instance, no access keys).

## Notes

- The IAM user `rutik-admin` still has broad permissions (AdministratorAccess)
  for learning purposes. A narrower policy for daily use is a future improvement.
- The CloudWatch Agent uses a separate IAM role with only
  CloudWatchAgentServerPolicy.
- No account IDs, sign-in URLs, or credentials are stored in this repository.