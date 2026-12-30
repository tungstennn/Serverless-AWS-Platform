# Serverless AWS Platform

An event-driven serverless platform built on AWS using Terraform and Python.

The project demonstrates modular Infrastructure as Code (IaC), asynchronous event processing, IAM security, monitoring and automated infrastructure provisioning.

## Architecture

![AWS Serverless Architecture](images/architecture_diagram.png)

## Key Features

- Modular and reusable Terraform infrastructure
- IAM-authenticated HTTP API using AWS Signature Version 4
- Asynchronous event processing with EventBridge and SQS
- Dead-letter queue for handling failed messages
- Least-privilege IAM policies
- CloudWatch alarms for errors, throttling and failed messages
- Remote Terraform state with encryption and state locking
- Automated Lambda packaging using Terraform

## Project Structure

```text
├── .github/
│   └── workflows/
├── envs/
│   ├── dev/
│   └── prod/
├── modules/
│   ├── ingestion/
│   ├── event-processing/
│   └── monitoring/
├── src/
│   ├── create_item.py
│   └── process_item.py
├── tests/
│   └── test_lambdas.py
└── .gitignore
```


## Environments

Dev: Local development using Floci and Docker.

Prod: AWS infrastructure with encrypted remote Terraform state and state locking.

## CI/CD

GitHub Actions runs the following checks on pull requests to main:

- Terraform formatting and validation

- Lambda unit tests using Python's unittest

Tests can also be run locally:

```bash
python3 -m unittest discover -s tests -v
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

- [x] Floci development environment
- [x] Multi-environment Terraform configuration
- [x] GitHub Actions CI/CD for automated testing
- [ ] AWS OIDC
- [ ] End-to-end integration testing
