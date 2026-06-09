# CLI Commands — Lab M8.01

## Step 1: Inventory AWS Resources (Scenario-based)

```bash
# List EC2 instances
aws ec2 describe-instances --query 'Reservations[*].Instances[*].[InstanceId,Tags[?Key==`Name`].Value|[0],State.Name,InstanceType,SubnetId]' --output table

# List RDS instances
aws rds describe-db-instances --query 'DBInstances[*].[DBInstanceIdentifier,DBInstanceClass,Engine,DBInstanceStatus,StorageEncrypted]' --output table

# List S3 buckets
aws s3 ls

# List security groups
aws ec2 describe-security-groups --query 'SecurityGroups[*].[GroupId,GroupName,Description]' --output table

# List IAM roles
aws iam list-roles --query 'Roles[*].[RoleName,Arn]' --output table
```

## Step 2: Bonus — Check S3 Bucket Encryption

```bash
chmod +x check-s3-encryption.sh
./check-s3-encryption.sh
```

## Step 3: Git Setup

```bash
# Initialize repository
git init

# Make script executable
chmod +x check-s3-encryption.sh

# Stage and commit all files
git add . && git commit -m "Lab M8.01: Classify security controls into provider vs tenant responsibility

- Inventoried three-tier AWS architecture (ALB, EC2, RDS, S3, IAM)
- Built responsibility matrix with 26 controls mapped to AWS vs customer
- Classified services by model: EC2 (IaaS), RDS (PaaS), S3 (PaaS/SaaS), ALB (PaaS)
- Identified 10 security gaps: 2 critical, 3 high, 3 medium, 2 low
- Produced gap analysis with prioritized remediation roadmap
- Wrote comprehensive shared responsibility assessment report
- Added bonus S3 encryption audit script (check-s3-encryption.sh)"
```

## Step 4: GitHub Repository

```bash
# Create GitHub repo and push
gh repo create ce-lab-classify-provider-tenant-controls --public --description "AWS Shared Responsibility Model analysis — 26 security controls mapped across EC2, RDS, S3, ALB for a three-tier architecture with gap analysis and remediation roadmap" --source=. --remote=origin --push

# Add topics
gh repo edit EricBorba/ce-lab-classify-provider-tenant-controls --add-topic aws --add-topic security --add-topic iam --add-topic ec2 --add-topic rds --add-topic s3 --add-topic shared-responsibility --add-topic cloud-security --add-topic bash --add-topic compliance
```
