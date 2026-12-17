# AWS Serverless File Pipeline

Terraform project for a serverless file-processing pipeline built around S3, DynamoDB, SQS, and Lambda.

## Project Layout

```text
terraform/
├── versions.tf
├── providers.tf
├── variables.tf
├── terraform.tfvars
├── locals.tf
├── main.tf
├── outputs.tf
└── modules/
    ├── storage/     # Added in storage commit: S3 bucket, encryption, lifecycle, DynamoDB table
    ├── messaging/   # Planned: SQS queue, DLQ, queue policy
    └── processor/   # Planned: Lambda, IAM, logs, event mapping
```

## Built

1. Initial Scaffold
    - Set up the root Terraform layout, .gitignore, and base project structure.

2. module.storage
    - Added S3 bucket with public access block, versioning, KMS/SSE encryption, and lifecycle rules.
    - Added pay-per-request DynamoDB table with point-in-time recovery enabled and module outputs.
    - Added S3 bucket TLS-only policy.