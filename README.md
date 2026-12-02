
# iCloudEMS AWS DevOps Assignment

## 1. EC2 Auto Scaling
- Launch Template: icloudems-web-template
- Auto Scaling Group: icloudems-web-asg
- Minimum: 1 | Desired: 2 | Maximum: 4
- CPU Target Tracking: 60%
- Availability Zones: ap-southeast-2b, ap-southeast-2c

## 2. RDS Database
- Instance: database-1
- Engine: MySQL
- Storage autoscaling: Enabled
- Maximum storage: 1000 GiB
- Automated backup retention: 7 days
- Read replicas and Aurora scaling: Design documented.

## 3. IAM and Security
- EC2 IAM role: iCloudEMS-EC2-S3-Role
- Attached policy: AmazonS3ReadOnlyAccess
- Custom policy: iCloudEMS-AnswerSheets-UploadOnly
- IAM user/group creation: Restricted by account permissions.

## 4. S3 Replication
- Source: icloudems-uploads-addy
- Destination: icloudems-uploads-addy-dr
- Versioning: Enabled
- Replication prefix: answer-sheets/
- Encryption: SSE-S3
- Public access: Blocked
- Lifecycle: Glacier Flexible Retrieval after 180 days
- Note: Both buckets are in ap-southeast-2, so this is Same-Region Replication (SRR), not Cross-Region Replication (CRR).

## 5. Backup and Disaster Recovery
- RDS automated backups: 7 days
- Cross-region snapshot copy: Initiated towards ap-south-2
- Point-in-time restore: Restore workflow performed for December 1, 2026, 10:15 AM IST.
- Snapshot copy automation script: scripts/copy-rds-snapshot.sh

## 6. Application Load Balancer
- ALB: icloudems-web-alb
- Target group: icloudems-web-tg
- Health check path: /health
- API target group: icloudems-api-tg
- Path rule: /api/*
- Stickiness: 3600 seconds
- Idle timeout: 120 seconds
- Deregistration delay: 300 seconds
- Note: Target health checks reported unhealthy; application health endpoint requires verification.
- HTTPS requires a verified domain and ACM certificate.

## 7. GitLab CI/CD
- Repository created.
- Branches: main, develop, feature/initial-setup
- Main branch protected.
- AWS credentials stored as CI/CD variables.
- Pipeline stages: lint, build, test.

## 8. Jenkins
- Jenkinsfile included as a pipeline template.
- Jenkins runtime execution and deployment are pending configuration.

## Security
- Never commit AWS access keys, secret keys, passwords, PEM files, or environment files.
- Use IAM roles and secure CI/CD credentials.
