# IAM Role for Lambda
module "lambda_role" {
  source = "../iam-role"
  count  = local.create_role ? 1 : 0

  name = local.iam_role_name

  assume_role_policy_statements = local.assume_role_policy_statements
  managed_policy_arns          = var.managed_policy_arns
  inline_policy_statements     = var.inline_policy_statements

  tags = var.tags
}

# CloudWatch Log Group
module "lambda_log_group" {
  source = "../cloudwatch-log-group"
  count  = local.create_count > 0 && var.cloudwatch_logs_retention_in_days != null ? 1 : 0

  name              = "/aws/lambda/${var.function_name}"
  retention_in_days = var.cloudwatch_logs_retention_in_days

  tags = var.tags
}

# Lambda Function
resource "aws_lambda_function" "this" {
  count = local.create_count

  function_name = var.function_name
  description   = var.description
  role          = local.create_role ? module.lambda_role[0].role_arn : var.iam_role_arn
  handler       = var.handler
  runtime       = var.runtime
  package_type  = var.package_type

  filename         = var.filename
  s3_bucket        = var.s3_bucket
  s3_key           = var.s3_key
  s3_object_version = var.s3_object_version
  image_uri        = var.image_uri

  memory_size                   = var.memory_size
  timeout                       = var.timeout
  reserved_concurrent_executions = var.reserved_concurrent_executions
  publish                       = var.publish

  environment {
    variables = var.environment_variables
  }

  dynamic "dead_letter_config" {
    for_each = var.dead_letter_config != null ? [var.dead_letter_config] : []
    content {
      target_arn = dead_letter_config.value.target_arn
    }
  }

  dynamic "vpc_config" {
    for_each = var.vpc_config != null ? [var.vpc_config] : []
    content {
      subnet_ids         = vpc_config.value.subnet_ids
      security_group_ids = vpc_config.value.security_group_ids
    }
  }

  dynamic "tracing_config" {
    for_each = var.tracing_config != null ? [var.tracing_config] : []
    content {
      mode = tracing_config.value.mode
    }
  }

  tags = var.tags

  depends_on = [
    module.lambda_log_group
  ]
}

# Lambda Function URL
resource "aws_lambda_function_url" "this" {
  count = local.create_count > 0 && var.create_function_url ? 1 : 0

  function_name      = aws_lambda_function.this[0].function_name
  authorization_type = var.function_url_authorization_type

  dynamic "cors" {
    for_each = var.function_url_cors != null ? [var.function_url_cors] : []
    content {
      allow_credentials = lookup(cors.value, "allow_credentials", null)
      allow_headers     = lookup(cors.value, "allow_headers", null)
      allow_methods     = lookup(cors.value, "allow_methods", null)
      allow_origins     = lookup(cors.value, "allow_origins", null)
      expose_headers    = lookup(cors.value, "expose_headers", null)
      max_age          = lookup(cors.value, "max_age", null)
    }
  }
}

# Lambda Permissions for Triggers
resource "aws_lambda_permission" "this" {
  for_each = local.create_count > 0 ? var.allowed_triggers : {}

  statement_id  = lookup(each.value, "statement_id", null) != null ? each.value.statement_id : (lookup(each.value, "statement_id_prefix", null) != null ? null : each.key)
  statement_id_prefix = lookup(each.value, "statement_id_prefix", null)
  action        = each.value.action
  function_name = aws_lambda_function.this[0].function_name
  principal     = each.value.principal
  source_arn    = lookup(each.value, "source_arn", null)
  source_account = lookup(each.value, "source_account", null)
  event_source_token = lookup(each.value, "event_source_token", null)
  qualifier     = lookup(each.value, "qualifier", null)
  function_url_auth_type = lookup(each.value, "function_url_auth_type", null)
}
