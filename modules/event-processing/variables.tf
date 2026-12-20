variable "resource_prefix" {
  description = "Naming prefix for AWS resources"
  type        = string
}

variable "lambda_timeout_seconds" {
  description = "Lambda timeout used to size the SQS visibility timeout"
  type        = number
}

variable "lambda_memory_mb" {
  description = "Lambda memory size in MB"
  type        = number
}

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