terraform {
  required_version = "~> 1.15.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }

    archive = {
      source  = "hashicorp/archive"
      version = "~> 2.0"
    }
  }
}

locals {
  floci_endpoint = "http://localhost:4566"
}

provider "aws" {
  region     = var.aws_region
  access_key = "test"
  secret_key = "test"

  skip_credentials_validation = true
  skip_metadata_api_check     = true

  allowed_account_ids = ["000000000000"]

  s3_use_path_style = true

  endpoints {
    apigatewayv2 = local.floci_endpoint
    lambda       = local.floci_endpoint
    dynamodb     = local.floci_endpoint
    events       = local.floci_endpoint
    sqs          = local.floci_endpoint
    s3           = local.floci_endpoint
    iam          = local.floci_endpoint
    cloudwatch   = local.floci_endpoint
    logs         = local.floci_endpoint
    sts          = local.floci_endpoint
    s3control    = local.floci_endpoint
  }

  default_tags {
    tags = {
      Project     = "dev"
      Environment = "development"
      ManagedBy   = "Terraform"
    }
  }
}

module "ingestion" {
  source = "../../modules/ingestion"

  dynamodb_table_name = var.dynamodb_table_name
  resource_prefix     = var.resource_prefix
  event_bus_arn       = module.event_processing.event_bus_arn
  event_bus_name      = module.event_processing.event_bus_name

  lambda_timeout_seconds = var.lambda_timeout_seconds
  lambda_memory_mb       = var.lambda_memory_mb
}

module "event_processing" {
  source = "../../modules/event-processing"

  resource_prefix        = var.resource_prefix
  lambda_timeout_seconds = var.lambda_timeout_seconds
  lambda_memory_mb       = var.lambda_memory_mb
  sqs_retention_seconds  = var.sqs_retention_seconds
  dlq_retention_seconds  = var.dlq_retention_seconds
  sqs_max_receive_count  = var.sqs_max_receive_count
}


module "monitoring" {
  source = "../../modules/monitoring"

  resource_prefix                 = var.resource_prefix
  ingestion_lambda_function_name  = module.ingestion.function_name
  processing_lambda_function_name = module.event_processing.process_item_lambda_function_name
  dlq_name                        = module.event_processing.process_item_dlq_name
}