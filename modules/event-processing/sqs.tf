resource "aws_sqs_queue" "process_item_dlq" {
  name                      = "${var.resource_prefix}-process-item-dlq"
  message_retention_seconds = var.dlq_retention_seconds
}

resource "aws_sqs_queue" "process_item" {
  name                       = "${var.resource_prefix}-process-item"
  visibility_timeout_seconds = var.lambda_timeout_seconds * 6
  message_retention_seconds  = var.sqs_retention_seconds

  redrive_policy = jsonencode({
    deadLetterTargetArn = aws_sqs_queue.process_item_dlq.arn
    maxReceiveCount     = var.sqs_max_receive_count
  })
}

resource "aws_sqs_queue_policy" "allow_eventbridge" {
  queue_url = aws_sqs_queue.process_item.url

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [{
      Effect = "Allow"

      Principal = {
        Service = "events.amazonaws.com"
      }

      Action   = "sqs:SendMessage"
      Resource = aws_sqs_queue.process_item.arn

      Condition = {
        ArnEquals = {
          "aws:SourceArn" = aws_cloudwatch_event_rule.item_created.arn
        }
      }
    }]
  })
}