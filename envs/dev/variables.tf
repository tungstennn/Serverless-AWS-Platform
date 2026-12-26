variable "aws_region" {
  description = "AWS deployment region"
  type        = string
}

variable "resource_prefix" {
  description = "Naming prefix for AWS resources"
  type        = string
}

variable "dynamodb_table_name" {
  description = "Name of the DynamoDB table"
  type        = string
}

# Lambda configuration

variable "lambda_timeout_seconds" {
  description = "Lambda execution timeout in seconds"
  type        = number
}

variable "lambda_memory_mb" {
  description = "Lambda allocated memory in MB"
  type        = number
}

# SQS configuration

variable "sqs_retention_seconds" {
  description = "Main queue message retention period"
  type        = number
}

variable "dlq_retention_seconds" {
  description = "Dead letter queue message retention period"
  type        = number
}

variable "sqs_max_receive_count" {
  description = "Maximum message receives before moving to the DLQ"
  type        = number
}