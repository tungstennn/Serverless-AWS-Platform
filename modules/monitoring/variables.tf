variable "resource_prefix" {
  description = "Naming prefix for AWS resources"
  type        = string
}

variable "ingestion_lambda_function_name" {
  type = string
}

variable "processing_lambda_function_name" {
  type = string
}

variable "dlq_name" {
  type = string
}