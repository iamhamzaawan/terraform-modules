output "role_id" {
  description = "IAM role ID"
  value       = var.create ? aws_iam_role.this[0].id : null
}

output "role_arn" {
  description = "IAM role ARN"
  value       = var.create ? aws_iam_role.this[0].arn : null
}

output "role_name" {
  description = "IAM role name"
  value       = var.create ? aws_iam_role.this[0].name : null
}

output "role_unique_id" {
  description = "IAM role unique ID"
  value       = var.create ? aws_iam_role.this[0].unique_id : null
}

