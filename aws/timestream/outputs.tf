output "db_instance_id" {
  description = "Timestream InfluxDB instance ID"
  value       = var.create ? aws_timestreaminfluxdb_db_instance.this[0].id : null
}

output "db_instance_arn" {
  description = "Timestream InfluxDB instance ARN"
  value       = var.create ? aws_timestreaminfluxdb_db_instance.this[0].arn : null
}

output "db_instance_endpoint" {
  description = "Timestream InfluxDB instance endpoint"
  value       = var.create ? aws_timestreaminfluxdb_db_instance.this[0].endpoint : null
}

output "db_instance_name" {
  description = "Timestream InfluxDB instance name"
  value       = var.create ? aws_timestreaminfluxdb_db_instance.this[0].name : null
}

output "db_instance_username" {
  description = "Timestream InfluxDB instance username"
  value       = var.create ? aws_timestreaminfluxdb_db_instance.this[0].username : null
}

output "security_group_id" {
  description = "Security group ID (if created)"
  value       = local.create_security_group ? module.security_group[0].security_group_id : null
}
