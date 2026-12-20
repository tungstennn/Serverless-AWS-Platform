output "table_name" {
  description = "Name of the DynamoDB table"
  value       = aws_dynamodb_table.items.name
}

output "table_arn" {
  description = "ARN of the DynamoDB table"
  value       = aws_dynamodb_table.items.arn
}

output "create_item_role_arn" {
  description = "ARN of the IAM role for the create_item Lambda function"
  value       = aws_iam_role.create_item.arn
}

output "function_name" {
  description = "Name of the create-item Lambda"
  value       = aws_lambda_function.create_item.function_name
}

output "function_arn" {
  description = "ARN of the create-item Lambda"
  value       = aws_lambda_function.create_item.arn
}

output "function_invoke_arn" {
  description = "Invocation ARN of the create-item Lambda"
  value       = aws_lambda_function.create_item.invoke_arn
}

output "api_gateway_url" {
  description = "URL of the API Gateway"
  value       = aws_apigatewayv2_api.items.api_endpoint
}