output "db_instance_id" {
  description = "RDS instance ID"
  value       = var.create ? aws_db_instance.this[0].id : null
}

output "db_instance_arn" {
  description = "RDS instance ARN"
  value       = var.create ? aws_db_instance.this[0].arn : null
}

output "db_instance_endpoint" {
  description = "RDS instance endpoint"
  value       = var.create ? aws_db_instance.this[0].endpoint : null
}

output "db_instance_address" {
  description = "RDS instance address"
  value       = var.create ? aws_db_instance.this[0].address : null
}

output "db_instance_port" {
  description = "RDS instance port"
  value       = var.create ? aws_db_instance.this[0].port : null
}

output "db_instance_name" {
  description = "RDS instance database name"
  value       = var.create ? aws_db_instance.this[0].db_name : null
}

output "db_instance_username" {
  description = "RDS instance master username"
  value       = var.create ? aws_db_instance.this[0].username : null
}

output "db_instance_password" {
  description = "RDS instance master password"
  value       = var.create && var.create_random_password ? random_password.master_password[0].result : null
  sensitive   = true
}

output "db_parameter_group_id" {
  description = "RDS parameter group ID (if created)"
  value       = var.create && length(var.parameters) > 0 ? aws_db_parameter_group.this[0].id : null
}

output "db_option_group_id" {
  description = "RDS option group ID"
  value       = var.create && length(var.options) > 0 ? aws_db_option_group.this[0].id : null
}

output "monitoring_role_arn" {
  description = "IAM role ARN for enhanced monitoring"
  value       = var.create && var.create_monitoring_role ? module.monitoring_role[0].role_arn : null
}

output "security_group_id" {
  description = "Security group ID (if created)"
  value       = var.create && var.create_security_group ? module.security_group[0].security_group_id : null
}

output "replica_security_group_id" {
  description = "Replica security group ID (if replicas exist)"
  value       = local.create_replicas ? module.replica_security_group[0].security_group_id : null
}

output "replica_instance_ids" {
  description = "Map of replica instance IDs"
  value       = var.create ? { for k, v in aws_db_instance.replica : k => v.id } : {}
}

output "replica_instance_endpoints" {
  description = "Map of replica instance endpoints"
  value       = var.create ? { for k, v in aws_db_instance.replica : k => v.endpoint } : {}
}

output "replica_instance_addresses" {
  description = "Map of replica instance addresses"
  value       = var.create ? { for k, v in aws_db_instance.replica : k => v.address } : {}
}

