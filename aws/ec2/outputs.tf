output "instance_id" {
  description = "EC2 instance ID"
  value       = var.create ? aws_instance.this[0].id : null
}

output "instance_arn" {
  description = "EC2 instance ARN"
  value       = var.create ? aws_instance.this[0].arn : null
}

output "instance_public_ip" {
  description = "Public IP address of the instance"
  value       = var.create ? aws_instance.this[0].public_ip : null
}

output "instance_private_ip" {
  description = "Private IP address of the instance"
  value       = var.create ? aws_instance.this[0].private_ip : null
}

output "instance_public_dns" {
  description = "Public DNS name of the instance"
  value       = var.create ? aws_instance.this[0].public_dns : null
}

output "instance_private_dns" {
  description = "Private DNS name of the instance"
  value       = var.create ? aws_instance.this[0].private_dns : null
}

output "security_group_id" {
  description = "Security group ID (if created)"
  value       = local.create_security_group ? module.security_group[0].security_group_id : null
}

output "iam_role_arn" {
  description = "IAM role ARN (if created)"
  value       = local.create_iam_instance_profile ? module.iam_role[0].role_arn : null
}

output "iam_role_name" {
  description = "IAM role name (if created)"
  value       = local.create_iam_instance_profile ? module.iam_role[0].role_name : null
}

output "iam_instance_profile_arn" {
  description = "IAM instance profile ARN (if created)"
  value       = local.create_iam_instance_profile ? aws_iam_instance_profile.this[0].arn : null
}

output "iam_instance_profile_name" {
  description = "IAM instance profile name (if created)"
  value       = local.create_iam_instance_profile ? aws_iam_instance_profile.this[0].name : null
}
