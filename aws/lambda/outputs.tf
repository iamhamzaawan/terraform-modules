output "function_name" {
  description = "Lambda function name"
  value       = var.create ? aws_lambda_function.this[0].function_name : null
}

output "function_arn" {
  description = "Lambda function ARN"
  value       = var.create ? aws_lambda_function.this[0].arn : null
}

output "function_invoke_arn" {
  description = "Lambda function invoke ARN"
  value       = var.create ? aws_lambda_function.this[0].invoke_arn : null
}

output "function_version" {
  description = "Lambda function version"
  value       = var.create ? aws_lambda_function.this[0].version : null
}

output "function_qualified_arn" {
  description = "Lambda function qualified ARN"
  value       = var.create ? aws_lambda_function.this[0].qualified_arn : null
}

output "function_url" {
  description = "Lambda function URL (if created)"
  value       = var.create && var.create_function_url ? aws_lambda_function_url.this[0].function_url : null
}

output "function_url_id" {
  description = "Lambda function URL ID (if created)"
  value       = var.create && var.create_function_url ? aws_lambda_function_url.this[0].function_url_id : null
}

output "iam_role_arn" {
  description = "IAM role ARN for the Lambda function"
  value       = local.create_role ? module.lambda_role[0].role_arn : (var.create ? var.iam_role_arn : null)
}

output "iam_role_name" {
  description = "IAM role name for the Lambda function"
  value       = local.create_role ? module.lambda_role[0].role_name : null
}

output "cloudwatch_log_group_name" {
  description = "CloudWatch log group name (if created)"
  value       = var.create && var.cloudwatch_logs_retention_in_days != null ? module.lambda_log_group[0].log_group_name : null
}
