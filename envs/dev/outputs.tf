output "api_url" {
  value = "${replace(module.ingestion.api_gateway_url, ".floci:", ".localhost:")}/items"
}

data "aws_caller_identity" "current" {}

output "aws_account_id" {
  value = data.aws_caller_identity.current.account_id
}

output "region" {
  value = var.aws_region
}

output "events_bucket" {
  value = module.event_processing.processed_events_bucket_name
}
