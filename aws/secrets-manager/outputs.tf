output "secret_ids" {
  description = "Map of Secrets Manager secret IDs"
  value       = var.create ? { for k, v in aws_secretsmanager_secret.this : k => v.id } : {}
}

output "secret_arns" {
  description = "Map of Secrets Manager secret ARNs"
  value       = var.create ? { for k, v in aws_secretsmanager_secret.this : k => v.arn } : {}
}

output "secret_names" {
  description = "Map of Secrets Manager secret names"
  value       = var.create ? { for k, v in aws_secretsmanager_secret.this : k => v.name } : {}
}

output "secret_versions" {
  description = "Map of Secrets Manager secret version IDs"
  value       = var.create ? { for k, v in aws_secretsmanager_secret_version.this : k => v.version_id } : {}
}
