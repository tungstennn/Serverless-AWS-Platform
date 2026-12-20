# Serverless AWS Platform

An event-driven serverless platform built on AWS using Terraform and Python.

The project demonstrates modular Infrastructure as Code (IaC), asynchronous event processing, IAM security, monitoring and automated infrastructure provisioning.

## Architecture

```mermaid
flowchart LR
    A[Client] --> B[API Gateway]
    B --> C[Ingestion Lambda]
    C --> D[DynamoDB]
    C --> E[EventBridge]
    E --> F[SQS]
    F --> G[Processing Lambda]
    G --> H[S3]
    F -. Failed messages .-> I[Dead Letter Queue]
```

## Key Features

- Modular and reusable Terraform infrastructure.
- IAM-authenticated HTTP API using AWS Signature Version 4.
- Asynchronous event processing with EventBridge and SQS.
- Dead-letter queue for handling failed messages.
- Least-privilege IAM policies.
- CloudWatch alarms for errors, throttling and failed messages.
- Remote Terraform state with encryption and state locking.
- Automated Lambda packaging using Terraform.

## Project Structure

```text
├── modules/
│   ├── ingestion/
│   ├── event-processing/
│   └── monitoring/
├── src/
│   ├── create_item.py
│   └── process_item.py
├── main.tf
├── backend.tf
├── variables.tf
├── outputs.tf
└── moved.tf
```

## Deployment

### Prerequisites

- Terraform
- AWS CLI with configured credentials
- An existing S3 bucket for Terraform state

Update `backend.tf` with your own state bucket details and create a `terraform.tfvars` file containing the required variables defined in `variables.tf`.

```bash
terraform init
terraform plan
terraform apply
```

Retrieve the deployed API endpoint:

```bash
terraform output -raw api_url
```

## Security

The API requires IAM-authenticated requests.

| Request | Expected response |
|---|---|
| Unauthenticated | 403 Forbidden |
| Authorised and valid | 201 Created |

AWS credentials, Terraform state files and Lambda build artifacts are excluded from version control.

## Cleanup

```bash
terraform destroy
```

Note: Destroying the infrastructure also deletes the processed event data in S3.

## Roadmap

- [ ] LocalStack development environment
- [ ] Multi-environment Terraform configuration
- [ ] GitHub Actions CI/CD with AWS OIDC
- [ ] Automated testing
