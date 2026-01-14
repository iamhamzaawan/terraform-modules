output "parameter_id" {
  description = "SSM parameter ID"
  value       = var.create ? aws_ssm_parameter.this[0].id : null
}

output "parameter_arn" {
  description = "SSM parameter ARN"
  value       = var.create ? aws_ssm_parameter.this[0].arn : null
}

output "parameter_name" {
  description = "SSM parameter name"
  value       = var.create ? aws_ssm_parameter.this[0].name : null
}

output "parameter_type" {
  description = "SSM parameter type"
  value       = var.create ? aws_ssm_parameter.this[0].type : null
}

output "parameter_value" {
  description = "SSM parameter value (sensitive)"
  value       = var.create ? aws_ssm_parameter.this[0].value : null
  sensitive   = true
}

output "parameter_version" {
  description = "SSM parameter version"
  value       = var.create ? aws_ssm_parameter.this[0].version : null
}

