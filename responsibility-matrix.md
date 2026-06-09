# Security Responsibility Matrix

## Service Model Classification

| Service | Model     | Justification                                              |
|---------|-----------|------------------------------------------------------------|
| EC2     | IaaS      | Customer manages OS, applications, data                    |
| RDS     | PaaS      | AWS manages OS; customer manages data and configuration    |
| S3      | PaaS/SaaS | AWS manages infrastructure; customer manages data and access |
| ALB     | PaaS      | AWS manages infrastructure; customer configures routing    |
| Lambda  | FaaS/PaaS | AWS manages OS and runtime; customer manages code          |

---

## Network Security

| Control          | AWS                        | Customer                          | Status              |
|------------------|----------------------------|-----------------------------------|---------------------|
| VPC isolation    | ✅ Hypervisor isolation     | ✅ VPC configuration, subnets     | ✅ Configured        |
| Security groups  | ✅ Infrastructure           | ✅ Rules configuration            | ⚠️ Review needed    |
| NACLs            | ✅ Infrastructure           | ✅ Rules configuration            | ✅ Configured        |
| DDoS protection  | ✅ AWS Shield Standard      | ✅ Enable Shield Advanced (opt.)  | ❌ Not enabled       |

---

## Compute Security (EC2)

| Control            | AWS                         | Customer                          | Status          |
|--------------------|-----------------------------|-----------------------------------|-----------------|
| Host OS            | ✅ Patching and security     | ❌ None                           | ✅ AWS Managed  |
| Guest OS           | ❌ None                      | ✅ Patching, hardening, antivirus | ⚠️ TODO         |
| Application security | ❌ None                   | ✅ Secure coding, dependencies    | ⚠️ TODO         |
| IAM role           | ✅ Infrastructure            | ✅ Policy configuration           | ✅ Configured   |
| Instance isolation | ✅ Hypervisor                | ❌ None                           | ✅ AWS Managed  |
| Physical security  | ✅ Data center guards/access | ❌ None                           | ✅ AWS Managed  |
| Hypervisor security| ✅ Hypervisor patching, isolation | ❌ None                      | ✅ AWS Managed  |

---

## Database Security (RDS)

| Control            | AWS                              | Customer                          | Status           |
|--------------------|----------------------------------|-----------------------------------|------------------|
| Database OS        | ✅ OS patching                   | ❌ None                           | ✅ AWS Managed   |
| Database engine    | ✅ Patching (with maint. window) | ✅ Schedule maintenance, test     | ✅ Configured    |
| Encryption at rest | ✅ KMS infrastructure            | ✅ Enable encryption, manage keys | ⚠️ TODO          |
| Network access     | ✅ Infrastructure                | ✅ Security groups, subnet placement | ✅ Private subnet |
| Backup             | ✅ Automated backups             | ✅ Configure retention, test restore | ⚠️ Test restore |
| Multi-AZ failover  | ✅ Infrastructure                | ✅ Enable Multi-AZ                | ❌ Not enabled   |

---

## Data Security (S3)

| Control                | AWS                         | Customer                          | Status              |
|------------------------|-----------------------------|-----------------------------------|---------------------|
| Storage infrastructure | ✅ Redundancy, durability   | ❌ None                           | ✅ AWS Managed      |
| Encryption at rest     | ✅ KMS infrastructure       | ✅ Enable encryption              | ⚠️ TODO             |
| Bucket policies        | ✅ Infrastructure            | ✅ Configure policies             | ⚠️ Review needed    |
| Public access          | ✅ Infrastructure            | ✅ Block Public Access setting    | ⚠️ TODO             |
| Versioning             | ✅ Infrastructure            | ✅ Enable versioning              | ❌ Not enabled       |

---

## Identity & Access Security

| Control             | AWS                          | Customer                            | Status           |
|---------------------|------------------------------|-------------------------------------|------------------|
| IAM infrastructure  | ✅ IAM service availability  | ❌ None                             | ✅ AWS Managed   |
| IAM policies        | ❌ None                      | ✅ Least privilege configuration    | ⚠️ Review needed |
| MFA enforcement     | ✅ Infrastructure             | ✅ Enable MFA for all users         | ⚠️ TODO          |
| Root account usage  | ✅ Infrastructure             | ✅ Disable root, use IAM users      | ⚠️ TODO          |
| Access key rotation | ❌ None                      | ✅ Rotate keys regularly            | ❌ Not done      |
