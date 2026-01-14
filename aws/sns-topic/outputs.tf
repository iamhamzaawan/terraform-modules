output "topic_id" {
  description = "SNS topic ID"
  value       = var.create ? aws_sns_topic.this[0].id : null
}

output "topic_arn" {
  description = "SNS topic ARN"
  value       = var.create ? aws_sns_topic.this[0].arn : null
}

output "topic_name" {
  description = "SNS topic name"
  value       = var.create ? aws_sns_topic.this[0].name : null
}

