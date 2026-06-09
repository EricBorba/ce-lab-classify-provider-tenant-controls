# Lab M8.01 — Classify Controls into Provider vs Tenant Responsibility

![AWS IAM](https://img.shields.io/badge/AWS-IAM-DD344C?logo=amazonaws&logoColor=white)
![AWS EC2](https://img.shields.io/badge/AWS-EC2-FF9900?logo=amazonec2&logoColor=white)
![AWS RDS](https://img.shields.io/badge/AWS-RDS%20PostgreSQL-527FFF?logo=amazonaws&logoColor=white)
![Amazon S3](https://img.shields.io/badge/AWS-S3-FF9900?logo=amazons3&logoColor=white)
![Bash](https://img.shields.io/badge/Bash-5.2-4EAA25?logo=gnubash&logoColor=white)

## Overview

Security responsibility matrix for a three-tier AWS web application (ALB + EC2 + RDS PostgreSQL). Classifies 26 security controls by owner (AWS vs customer) across the AWS Shared Responsibility Model, with a prioritized gap analysis and remediation roadmap.

## Architecture

```
[Internet]
    |
[ALB — public subnet]     <- Web tier
    |
[EC2 Node.js — private subnet]  <- App tier
    |
[RDS PostgreSQL — private subnet]  <- Data tier
```

## Deliverables

| File | Description |
|------|-------------|
| [security-inventory.md](security-inventory.md) | AWS resource inventory (EC2, RDS, S3, VPC, IAM) |
| [responsibility-matrix.md](responsibility-matrix.md) | 26 controls mapped to AWS vs customer ownership |
| [gap-analysis.md](gap-analysis.md) | 10 prioritized security gaps with remediation actions |
| [assessment-report.md](assessment-report.md) | Comprehensive shared responsibility assessment report |
| [check-s3-encryption.sh](check-s3-encryption.sh) | Bonus: script to audit S3 bucket encryption status |

## Key Findings

- **2 Critical gaps**: S3 encryption missing, EC2 OS patching not automated
- **3 High gaps**: Security group over-permission, RDS unencrypted, MFA not enforced
- **Service models**: EC2 (IaaS), RDS (PaaS), S3 (PaaS/SaaS), ALB (PaaS)

## Running the Encryption Audit Script

```bash
chmod +x check-s3-encryption.sh
./check-s3-encryption.sh
```

Requires AWS CLI configured with appropriate IAM permissions (`s3:ListBuckets`, `s3:GetEncryptionConfiguration`).
