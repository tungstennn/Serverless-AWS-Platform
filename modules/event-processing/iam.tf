
resource "aws_iam_role" "process_item" {
  name = "${var.resource_prefix}-process-item-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"

    Statement = [{
      Effect = "Allow"
      Principal = {
        Service = "lambda.amazonaws.com"
      }
      Action = "sts:AssumeRole"
    }]
  })
}

resource "aws_iam_role_policy" "process_item" {
  name = "process-item-permissions"
  role = aws_iam_role.process_item.name

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [{
      Effect = "Allow"

      Action = [
        "sqs:ReceiveMessage",
        "sqs:DeleteMessage",
        "sqs:GetQueueAttributes"
      ]

      Resource = aws_sqs_queue.process_item.arn
    }]
  })
}



resource "aws_iam_role_policy" "process_item_s3" {
  name = "process-item-s3-permissions"
  role = aws_iam_role.process_item.name

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [{
      Effect   = "Allow"
      Action   = "s3:PutObject"
      Resource = "${aws_s3_bucket.processed_events.arn}/processed/*"
    }]
  })
}


resource "aws_iam_role_policy_attachment" "process_item_logging" {
  role       = aws_iam_role.process_item.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
}