# AWS Resource Inventory

## Compute
- EC2 Instance: i-abc123 (web-server-1) — t3.micro, public subnet, Amazon Linux 2
- EC2 Instance: i-def456 (app-server-1) — t3.micro, private subnet, Amazon Linux 2

## Load Balancer
- ALB: web-alb — public-facing, listeners on port 80/443

## Database
- RDS PostgreSQL: main-database — db.t3.micro, multi-AZ disabled, StorageEncrypted: false

## Storage
- S3 Bucket: my-app-assets — encryption: not enabled, versioning: disabled, public access block: not configured

## Networking
- VPC: vpc-xyz789
- Security Groups: sg-web (ALB), sg-app (EC2 app tier), sg-db (RDS)
- Subnets: public (web tier), private (app tier), private (data tier)

## Identity
- IAM Role: ec2-app-role — attached to app-server-1, grants S3 and RDS access
