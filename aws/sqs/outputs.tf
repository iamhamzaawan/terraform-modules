output "queue_id" {
  description = "SQS queue ID"
  value       = var.create ? aws_sqs_queue.this[0].id : null
}

output "queue_arn" {
  description = "SQS queue ARN"
  value       = var.create ? aws_sqs_queue.this[0].arn : null
}

output "queue_url" {
  description = "SQS queue URL"
  value       = var.create ? aws_sqs_queue.this[0].url : null
}

output "queue_name" {
  description = "SQS queue name"
  value       = var.create ? aws_sqs_queue.this[0].name : null
}

output "dlq_id" {
  description = "Dead letter queue ID (if created)"
  value       = var.create && var.create_dlq ? aws_sqs_queue.dlq[0].id : null
}

output "dlq_arn" {
  description = "Dead letter queue ARN (if created)"
  value       = var.create && var.create_dlq ? aws_sqs_queue.dlq[0].arn : null
}

output "dlq_url" {
  description = "Dead letter queue URL (if created)"
  value       = var.create && var.create_dlq ? aws_sqs_queue.dlq[0].url : null
}

output "dlq_name" {
  description = "Dead letter queue name (if created)"
  value       = var.create && var.create_dlq ? aws_sqs_queue.dlq[0].name : null
}
