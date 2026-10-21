variable "project_name" {
  description = "Name of the project"
  type        = string
}

variable "environment" {
  description = "Deployment environment"
  type        = string
}

variable "delay_seconds" {
  description = "Delay seconds for the SQS queue"
  type        = number
}