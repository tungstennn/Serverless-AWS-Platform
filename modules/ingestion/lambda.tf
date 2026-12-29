
data "archive_file" "create_item" {
  type        = "zip"
  source_file = "${path.module}/../../src/create_item.py"
  output_path = "${path.module}/../../src/create_item.zip"
}



resource "aws_lambda_function" "create_item" {
  function_name = "${var.resource_prefix}-create-item"
  role          = aws_iam_role.create_item.arn
  handler       = "create_item.lambda_handler"
  runtime       = "python3.12"

  filename         = data.archive_file.create_item.output_path
  source_code_hash = data.archive_file.create_item.output_base64sha256

  timeout     = var.lambda_timeout_seconds
  memory_size = var.lambda_memory_mb

  environment {
    variables = {
      TABLE_NAME     = aws_dynamodb_table.items.name
      EVENT_BUS_NAME = var.event_bus_name
    }
  }

  depends_on = [
    aws_iam_role_policy.create_item,
    aws_iam_role_policy_attachment.create_item_logging
  ]
}
