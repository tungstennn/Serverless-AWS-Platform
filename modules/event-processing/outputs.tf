output "event_bus_arn" {
  value = aws_cloudwatch_event_bus.event_bus.arn
}

output "event_bus_name" {
  value = aws_cloudwatch_event_bus.event_bus.name
}

# Amendment: expose queue identifiers needed by root-level worker and alarm resources.
output "process_item_queue_arn" {
  value = aws_sqs_queue.process_item.arn
}

output "process_item_dlq_name" {
  value = aws_sqs_queue.process_item_dlq.name
}

output "processed_events_bucket_arn" {
  value = aws_s3_bucket.processed_events.arn
}

output "processed_events_bucket_name" {
  value = aws_s3_bucket.processed_events.bucket
}

output "process_item_lambda_function_name" {
  value = aws_lambda_function.process_item.function_name
}