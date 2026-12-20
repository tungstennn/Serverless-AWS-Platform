variable "dynamodb_table_name" {
  description = "Name of the DynamoDB table"
  type        = string
}


variable "resource_prefix" {
  description = "Naming prefix for AWS resources"
  type        = string
}


variable "event_bus_arn" {
  description = "ARN of the EventBridge event bus"
  type        = string
}

variable "event_bus_name" {
  description = "Name of the EventBridge event bus"
  type        = string
}

variable "lambda_timeout_seconds" {
  description = "Lambda execution timeout in seconds"
  type        = number
}

variable "lambda_memory_mb" {
  description = "Lambda allocated memory in MB"
  type        = number
}