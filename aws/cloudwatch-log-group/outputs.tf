output "cloudwatch_log_group_name" {
  description = "Name of the CloudWatch log group"
  value       = var.create ? aws_cloudwatch_log_group.this[0].name : null
}

output "cloudwatch_log_group_arn" {
  description = "ARN of the CloudWatch log group"
  value       = var.create ? aws_cloudwatch_log_group.this[0].arn : null
}

