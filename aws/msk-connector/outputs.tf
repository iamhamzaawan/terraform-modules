output "connector_id" {
  description = "MSK connector ID"
  value       = var.create ? aws_mskconnect_connector.this[0].id : null
}

output "connector_arn" {
  description = "MSK connector ARN"
  value       = var.create ? aws_mskconnect_connector.this[0].arn : null
}

output "connector_name" {
  description = "MSK connector name"
  value       = var.create ? aws_mskconnect_connector.this[0].name : null
}

output "custom_plugin_arn" {
  description = "Custom plugin ARN"
  value       = var.create ? aws_mskconnect_custom_plugin.this[0].arn : null
}

output "worker_configuration_arn" {
  description = "Worker configuration ARN"
  value       = var.create ? aws_mskconnect_worker_configuration.this[0].arn : null
}

output "iam_role_arn" {
  description = "IAM role ARN for the connector"
  value       = var.create ? module.connector_role[0].role_arn : null
}

output "cloudwatch_log_group_name" {
  description = "CloudWatch log group name (if created)"
  value       = local.create_cloudwatch_log_group ? module.cloudwatch_log_group[0].log_group_name : null
}
