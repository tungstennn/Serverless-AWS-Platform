resource "aws_sqs_queue" "process_item" {
  name = "${var.project_name}-${var.environment}-process-item"
  delay_seconds = var.delay_seconds
}