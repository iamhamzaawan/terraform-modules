output "cluster_id" {
  description = "Aurora cluster ID"
  value       = local.cluster_id
}

output "cluster_arn" {
  description = "Aurora cluster ARN"
  value       = var.create && var.cluster_id == null ? aws_rds_cluster.this[0].arn : (var.cluster_id != null ? try(data.aws_rds_cluster.existing[0].arn, null) : null)
}

output "cluster_endpoint" {
  description = "Aurora cluster endpoint"
  value       = var.create && var.cluster_id == null ? aws_rds_cluster.this[0].endpoint : (var.cluster_id != null ? try(data.aws_rds_cluster.existing[0].endpoint, null) : null)
}

output "cluster_reader_endpoint" {
  description = "Aurora cluster reader endpoint"
  value       = var.create && var.cluster_id == null ? aws_rds_cluster.this[0].reader_endpoint : (var.cluster_id != null ? try(data.aws_rds_cluster.existing[0].reader_endpoint, null) : null)
}

output "cluster_database_name" {
  description = "Aurora cluster database name"
  value       = var.create && var.cluster_id == null ? aws_rds_cluster.this[0].database_name : (var.cluster_id != null ? try(data.aws_rds_cluster.existing[0].database_name, null) : null)
}

output "cluster_master_username" {
  description = "Aurora cluster master username"
  value       = var.create && var.cluster_id == null ? aws_rds_cluster.this[0].master_username : (var.cluster_id != null ? try(data.aws_rds_cluster.existing[0].master_username, null) : null)
}

output "cluster_master_password" {
  description = "Aurora cluster master password (if manage_master_user_password is false)"
  value       = var.create && !var.manage_master_user_password ? var.master_password : null
  sensitive   = true
}

output "cluster_port" {
  description = "Aurora cluster port"
  value       = var.create && var.cluster_id == null ? aws_rds_cluster.this[0].port : (var.cluster_id != null ? try(data.aws_rds_cluster.existing[0].port, null) : null)
}

output "cluster_instance_endpoints" {
  description = "Map of Aurora instance endpoints"
  value       = local.create_instances ? { for k, v in aws_rds_cluster_instance.this : k => v.endpoint } : {}
}

output "cluster_instance_ids" {
  description = "Map of Aurora instance IDs"
  value       = local.create_instances ? { for k, v in aws_rds_cluster_instance.this : k => v.id } : {}
}

output "security_group_id" {
  description = "Security group ID (if created)"
  value       = local.create_count > 0 && var.create_security_group ? module.security_group[0].security_group_id : null
}

output "monitoring_role_arn" {
  description = "IAM role ARN for enhanced monitoring"
  value       = local.create_count > 0 && var.create_monitoring_role ? module.monitoring_role[0].role_arn : null
}

