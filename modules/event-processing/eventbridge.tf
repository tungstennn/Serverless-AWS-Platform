
# Amendment: event-processing owns the complete EventBridge-to-SQS route.
resource "aws_cloudwatch_event_bus" "event_bus" {
  name = var.resource_prefix
}

resource "aws_cloudwatch_event_rule" "item_created" {
  name           = "${var.resource_prefix}-item-created"
  description    = "Matches item creation events"
  event_bus_name = aws_cloudwatch_event_bus.event_bus.name

  event_pattern = jsonencode({
    source        = ["serverless-platform"]
    "detail-type" = ["item.created"]
  })
}

resource "aws_cloudwatch_event_target" "process_item" {
  rule           = aws_cloudwatch_event_rule.item_created.name
  event_bus_name = aws_cloudwatch_event_bus.event_bus.name
  target_id      = "process-item-queue"
  arn            = aws_sqs_queue.process_item.arn

  depends_on = [aws_sqs_queue_policy.allow_eventbridge]
}