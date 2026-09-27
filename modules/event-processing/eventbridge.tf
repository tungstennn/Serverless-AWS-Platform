resource "aws_cloudwatch_event_bus" "cw_event_bus" {
  name = "${var.project_name}-${var.environment}"
}