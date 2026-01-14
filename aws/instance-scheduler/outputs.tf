output "schedule_group_name" {
  description = "EventBridge Scheduler group name"
  value       = var.create ? aws_scheduler_schedule_group.this[0].name : null
}

output "start_schedule_arn" {
  description = "ARN of the start schedule"
  value       = var.create ? aws_scheduler_schedule.start[0].arn : null
}

output "stop_schedule_arn" {
  description = "ARN of the stop schedule"
  value       = var.create ? aws_scheduler_schedule.stop[0].arn : null
}

output "iam_role_arn" {
  description = "IAM role ARN for the scheduler"
  value       = var.create ? module.scheduler_role[0].role_arn : null
}
