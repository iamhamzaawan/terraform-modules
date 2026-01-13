output "repository_arn" {
  description = "Full ARN of the repository"
  value       = var.create ? aws_ecr_repository.this[0].arn : null
}

output "repository_name" {
  description = "Name of the repository"
  value       = var.create ? aws_ecr_repository.this[0].name : null
}

output "repository_url" {
  description = "The URL of the repository"
  value       = var.create ? aws_ecr_repository.this[0].repository_url : null
}

output "registry_id" {
  description = "The registry ID where the repository was created"
  value       = var.create ? aws_ecr_repository.this[0].registry_id : null
}

output "repository_uri" {
  description = "The URI of the repository"
  value       = var.create ? aws_ecr_repository.this[0].repository_url : null
}

