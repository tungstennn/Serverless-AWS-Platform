moved {
  from = aws_dynamodb_table.items
  to   = module.ingestion.aws_dynamodb_table.items
}

moved {
  from = aws_iam_role_policy.create_item
  to   = module.ingestion.aws_iam_role_policy.create_item
}

moved {
  from = aws_iam_role.create_item
  to   = module.ingestion.aws_iam_role.create_item
}

moved {
  from = aws_iam_role_policy_attachment.create_item_logging
  to   = module.ingestion.aws_iam_role_policy_attachment.create_item_logging
}

moved {
  from = aws_lambda_function.create_item
  to   = module.ingestion.aws_lambda_function.create_item
}

moved {
  from = aws_apigatewayv2_api.items
  to   = module.ingestion.aws_apigatewayv2_api.items
}

moved {
  from = aws_apigatewayv2_integration.create_item
  to   = module.ingestion.aws_apigatewayv2_integration.create_item
}

moved {
  from = aws_apigatewayv2_route.create_item
  to   = module.ingestion.aws_apigatewayv2_route.create_item
}

moved {
  from = aws_apigatewayv2_stage.default
  to   = module.ingestion.aws_apigatewayv2_stage.default
}


moved {
  from = aws_lambda_permission.api_gateway
  to   = module.ingestion.aws_lambda_permission.api_gateway
}

# Amendment: event-routing state now belongs to the event_processing module.
moved {
  from = aws_cloudwatch_event_bus.event_bus
  to   = module.event_processing.aws_cloudwatch_event_bus.event_bus
}

moved {
  from = aws_cloudwatch_event_rule.item_created
  to   = module.event_processing.aws_cloudwatch_event_rule.item_created
}

moved {
  from = aws_cloudwatch_event_target.process_item
  to   = module.event_processing.aws_cloudwatch_event_target.process_item
}

moved {
  from = aws_sqs_queue.process_item
  to   = module.event_processing.aws_sqs_queue.process_item
}

moved {
  from = aws_sqs_queue.process_item_dlq
  to   = module.event_processing.aws_sqs_queue.process_item_dlq
}

moved {
  from = aws_sqs_queue_policy.allow_eventbridge
  to   = module.event_processing.aws_sqs_queue_policy.allow_eventbridge
}


moved {
  from = aws_s3_bucket.processed_events
  to   = module.event_processing.aws_s3_bucket.processed_events
}

moved {
  from = aws_s3_bucket_public_access_block.processed_events
  to   = module.event_processing.aws_s3_bucket_public_access_block.processed_events
}

moved {
  from = aws_iam_role.process_item
  to   = module.event_processing.aws_iam_role.process_item
}

moved {
  from = aws_iam_role_policy.process_item
  to   = module.event_processing.aws_iam_role_policy.process_item
}

moved {
  from = aws_iam_role_policy_attachment.process_item_s3
  to   = module.event_processing.aws_iam_role_policy_attachment.process_item_s3
}

moved {
  from = aws_iam_role_policy_attachment.process_item_logging
  to   = module.event_processing.aws_iam_role_policy_attachment.process_item_logging
}

moved {
  from = aws_lambda_function.process_item
  to   = module.event_processing.aws_lambda_function.process_item
}

moved {
  from = aws_lambda_event_source_mapping.process_item
  to   = module.event_processing.aws_lambda_event_source_mapping.process_item
}

moved {
  from = aws_iam_role_policy.process_item_s3
  to   = module.event_processing.aws_iam_role_policy.process_item_s3
}

moved {
  from = aws_cloudwatch_metric_alarm.create_item_errors
  to   = module.monitoring.aws_cloudwatch_metric_alarm.create_item_errors
}


moved {
  from = aws_cloudwatch_metric_alarm.process_item_errors
  to   = module.monitoring.aws_cloudwatch_metric_alarm.process_item_errors
}

moved {
  from = aws_cloudwatch_metric_alarm.create_item_throttles
  to   = module.monitoring.aws_cloudwatch_metric_alarm.create_item_throttles
}

moved {
  from = aws_cloudwatch_metric_alarm.process_item_throttles
  to   = module.monitoring.aws_cloudwatch_metric_alarm.process_item_throttles
}

moved {
  from = aws_cloudwatch_metric_alarm.dlq_messages
  to   = module.monitoring.aws_cloudwatch_metric_alarm.dlq_messages
}
