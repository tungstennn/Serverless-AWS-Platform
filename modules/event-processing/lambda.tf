data "archive_file" "process_item" {
  type        = "zip"
  source_file = "${path.module}/../../src/process_item.py"
  output_path = "${path.module}/../../src/process_item.zip"
}

resource "aws_lambda_function" "process_item" {
  function_name = "${var.resource_prefix}-process-item"
  role          = aws_iam_role.process_item.arn
  handler       = "process_item.lambda_handler"
  runtime       = "python3.12"

  filename         = data.archive_file.process_item.output_path
  source_code_hash = data.archive_file.process_item.output_base64sha256

  timeout     = var.lambda_timeout_seconds
  memory_size = var.lambda_memory_mb

  depends_on = [
    aws_iam_role_policy.process_item,
    aws_iam_role_policy_attachment.process_item_logging,
    aws_iam_role_policy.process_item_s3
  ]

  environment {
    variables = {
      BUCKET_NAME =  aws_s3_bucket.processed_events.bucket
    }
  }

}

resource "aws_lambda_event_source_mapping" "process_item" {
  event_source_arn = aws_sqs_queue.process_item.arn
  function_name    = aws_lambda_function.process_item.arn

  batch_size = 1
  enabled    = true

  depends_on = [aws_iam_role_policy.process_item]
}