resource "aws_sqs_queue" "process_item_dlq" {
  name = "${var.project_name}-${var.environment}-process-item-dlq"
}