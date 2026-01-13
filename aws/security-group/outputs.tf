output "security_group_id" {
  description = "ID of the security group"
  value       = var.create ? aws_security_group.this[0].id : null
}

output "security_group_arn" {
  description = "ARN of the security group"
  value       = var.create ? aws_security_group.this[0].arn : null
}

output "security_group_vpc_id" {
  description = "VPC ID of the security group"
  value       = var.create ? aws_security_group.this[0].vpc_id : null
}

output "security_group_owner_id" {
  description = "Owner ID of the security group"
  value       = var.create ? aws_security_group.this[0].owner_id : null
}

output "security_group_name" {
  description = "Name of the security group"
  value       = var.create ? aws_security_group.this[0].name : null
}

