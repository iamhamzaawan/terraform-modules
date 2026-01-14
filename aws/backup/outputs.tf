output "vault_id" {
  description = "Backup vault ID"
  value       = var.create ? aws_backup_vault.this[0].id : null
}

output "vault_arn" {
  description = "Backup vault ARN"
  value       = var.create ? aws_backup_vault.this[0].arn : null
}

output "plan_id" {
  description = "Backup plan ID"
  value       = var.create ? aws_backup_plan.this[0].id : null
}

output "plan_arn" {
  description = "Backup plan ARN"
  value       = var.create ? aws_backup_plan.this[0].arn : null
}

output "selection_ids" {
  description = "Map of backup selection IDs"
  value       = var.create ? { for k, v in aws_backup_selection.this : k => v.id } : {}
}

output "backup_role_arn" {
  description = "IAM role ARN for backup"
  value       = var.create ? module.backup_role[0].role_arn : null
}
