output "key_id" {
  description = "The globally unique identifier for the key"
  value       = var.create ? aws_kms_key.this[0].key_id : null
}

output "key_arn" {
  description = "The Amazon Resource Name (ARN) of the key"
  value       = var.create ? aws_kms_key.this[0].arn : null
}

output "alias_arns" {
  description = "Map of alias names to their ARNs"
  value = var.create ? {
    for alias_name, alias in aws_kms_alias.this : alias_name => alias.arn
  } : {}
}

output "alias_names" {
  description = "Map of alias names to their full names"
  value = var.create ? {
    for alias_name, alias in aws_kms_alias.this : alias_name => alias.name
  } : {}
}

