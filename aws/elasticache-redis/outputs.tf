output "replication_group_id" {
  description = "ElastiCache replication group ID"
  value       = var.create ? aws_elasticache_replication_group.this[0].id : null
}

output "replication_group_arn" {
  description = "ElastiCache replication group ARN"
  value       = var.create ? aws_elasticache_replication_group.this[0].arn : null
}

output "configuration_endpoint_address" {
  description = "Configuration endpoint address (for cluster mode)"
  value       = var.create ? aws_elasticache_replication_group.this[0].configuration_endpoint_address : null
}

output "primary_endpoint_address" {
  description = "Primary endpoint address"
  value       = var.create ? aws_elasticache_replication_group.this[0].primary_endpoint_address : null
}

output "reader_endpoint_address" {
  description = "Reader endpoint address"
  value       = var.create ? aws_elasticache_replication_group.this[0].reader_endpoint_address : null
}

output "port" {
  description = "Port number"
  value       = var.create ? aws_elasticache_replication_group.this[0].port : null
}

output "security_group_id" {
  description = "Security group ID (if created)"
  value       = var.create && var.create_security_group ? module.security_group[0].security_group_id : null
}

output "parameter_group_id" {
  description = "Parameter group ID (if created)"
  value       = local.create_parameter_group ? aws_elasticache_parameter_group.this[0].id : null
}

output "subnet_group_id" {
  description = "Subnet group ID"
  value       = var.create ? aws_elasticache_subnet_group.this[0].id : null
}
