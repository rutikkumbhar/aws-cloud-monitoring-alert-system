# Security Setup

This document records the security steps I actually completed on my AWS account
before building the monitoring project.

## Completed

- Root user protected with multi-factor authentication (MFA).
- A separate IAM user was created for daily work, with MFA enabled.
- No access keys were created. Console login only.
- A monthly cost budget with an email alert was created.

## Notes

- The IAM user currently has broad permissions for learning purposes.
  For the monitoring project, a separate least-privilege role will be created
  (planned, not yet done).
- No account IDs, sign-in URLs, or credentials are stored in this repository.