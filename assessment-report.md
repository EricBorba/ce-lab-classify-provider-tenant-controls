# AWS Shared Responsibility Assessment Report

## Executive Summary

This report documents the security responsibilities for a three-tier web application running on AWS. Using the AWS Shared Responsibility Model as a framework, we classified 26 security controls across network, compute, database, storage, and identity domains. We identified 10 gaps — 2 critical, 3 high, 3 medium, 2 low — that require remediation to achieve a minimum security baseline.

---

## Architecture Overview

| Tier      | Service           | Subnet     |
|-----------|-------------------|------------|
| Web       | ALB + EC2         | Public     |
| App       | EC2 (Node.js)     | Private    |
| Data      | RDS PostgreSQL    | Private    |
| Storage   | S3                | N/A        |
| Identity  | IAM               | N/A        |

---

## Service Model Classification

| Service | Model     | Customer Responsibility Level | Justification                                              |
|---------|-----------|-------------------------------|------------------------------------------------------------|
| EC2     | IaaS      | High                          | Customer owns OS, runtime, application, data               |
| RDS     | PaaS      | Medium                        | AWS owns OS; customer owns data, config, encryption        |
| S3      | PaaS/SaaS | Medium                        | AWS owns infrastructure; customer owns data access control |
| ALB     | PaaS      | Low                           | AWS owns infrastructure; customer configures routing/TLS   |
| Lambda  | FaaS/PaaS | Low-Medium                    | AWS owns OS and runtime; customer owns code                |

---

## Responsibility Matrix

See [responsibility-matrix.md](responsibility-matrix.md) for the full control-by-control breakdown across all service categories.

**Controls documented:** 26  
**AWS-managed:** 14  
**Customer-managed:** 12  
**Shared:** 0 (classified as primary owner)

---

## Gap Analysis

See [gap-analysis.md](gap-analysis.md) for the full prioritized gap list.

### Summary by Priority

| Priority | Count | Controls                                                  |
|----------|-------|-----------------------------------------------------------|
| Critical | 2     | S3 encryption, EC2 OS patching                            |
| High     | 3     | Security group audit, RDS encryption, MFA enforcement     |
| Medium   | 3     | S3 versioning, RDS Multi-AZ, S3 Block Public Access       |
| Low      | 2     | IAM key rotation, App security scanning                   |

---

## Recommendations

| # | Action                                               | Timeline |
|---|------------------------------------------------------|----------|
| 1 | Enable S3 default encryption on `my-app-assets`      | 1 day    |
| 2 | Deploy AWS Systems Manager Patch Manager for EC2     | 3 days   |
| 3 | Conduct security group audit, remove 0.0.0.0/0 rules | 2 days   |
| 4 | Enforce MFA for all IAM users                        | 1 day    |
| 5 | Migrate RDS to encrypted instance                    | 1 week   |
| 6 | Enable S3 versioning                                 | 1 day    |
| 7 | Enable RDS Multi-AZ                                  | 2 days   |
| 8 | Enable S3 Block Public Access at account level       | 1 day    |

---

## Cross-Reference with AWS Documentation

All classifications in this report were verified against the following official AWS sources:

| Classification | AWS Reference |
|----------------|---------------|
| Physical security, hypervisor — AWS managed | [AWS Shared Responsibility Model](https://aws.amazon.com/compliance/shared-responsibility-model/) |
| EC2 as IaaS — customer owns OS and above | [AWS Shared Responsibility Model](https://aws.amazon.com/compliance/shared-responsibility-model/) |
| RDS as PaaS — AWS manages OS and engine patching | [Amazon RDS Security](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/UsingWithRDS.html) |
| S3 encryption — customer responsibility to enable | [Amazon S3 Server-Side Encryption](https://docs.aws.amazon.com/AmazonS3/latest/userguide/serv-side-encryption.html) |
| S3 Block Public Access — customer responsibility | [S3 Block Public Access](https://docs.aws.amazon.com/AmazonS3/latest/userguide/access-control-block-public-access.html) |
| IAM MFA enforcement — customer responsibility | [IAM Best Practices](https://docs.aws.amazon.com/IAM/latest/UserGuide/best-practices.html) |
| Security group rules — customer responsibility | [Security Groups for EC2](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-security-groups.html) |
| RDS encryption at rest — customer must enable at creation | [Encrypting Amazon RDS Resources](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/Overview.Encryption.html) |

All customer responsibilities identified in this report align with AWS guidance that the customer configures, enables, and manages these controls — AWS only provides the underlying infrastructure capability.

---

## Conclusion

The shared responsibility model makes clear that AWS secures the underlying infrastructure (physical, hypervisor, managed services), while the customer is responsible for everything built on top: OS hardening, application security, encryption configuration, identity management, and network access controls. The 5 critical/high gaps identified must be remediated within 2 weeks to achieve a minimum security baseline. The 5 medium/low gaps should be addressed within the next sprint cycle.
