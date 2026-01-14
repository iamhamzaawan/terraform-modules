output "cloudtrail_id" {
  description = "CloudTrail ID"
  value       = var.create ? aws_cloudtrail.this[0].id : null
}

output "cloudtrail_arn" {
  description = "CloudTrail ARN"
  value       = var.create ? aws_cloudtrail.this[0].arn : null
}

output "cloudtrail_home_region" {
  description = "CloudTrail home region"
  value       = var.create ? aws_cloudtrail.this[0].home_region : null
}

output "s3_bucket_id" {
  description = "S3 bucket ID for CloudTrail logs"
  value       = local.create_s3_bucket ? module.s3_bucket[0].s3_bucket_id : (local.use_existing_s3_bucket ? local.s3_bucket_id : null)
}

output "s3_bucket_arn" {
  description = "S3 bucket ARN for CloudTrail logs"
  value       = local.s3_bucket_arn_value
}

output "cloudwatch_logs_group_name" {
  description = "CloudWatch log group name (if created)"
  value       = var.create && (var.cloud_watch_logs_role_arn != null || local.create_cloudwatch_logs_role) ? module.cloudwatch_log_group[0].log_group_name : null
}

output "cloudwatch_logs_role_arn" {
  description = "IAM role ARN for CloudWatch Logs (if created)"
  value       = local.create_cloudwatch_logs_role ? module.cloudwatch_logs_role[0].role_arn : null
}
