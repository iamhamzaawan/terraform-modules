output "detector_id" {
  description = "GuardDuty detector ID"
  value       = var.create ? aws_guardduty_detector.this[0].id : null
}

output "detector_arn" {
  description = "GuardDuty detector ARN"
  value       = var.create ? aws_guardduty_detector.this[0].arn : null
}

output "detector_account_id" {
  description = "GuardDuty detector account ID"
  value       = var.create ? aws_guardduty_detector.this[0].account_id : null
}

output "detector_finding_publishing_frequency" {
  description = "GuardDuty detector finding publishing frequency"
  value       = var.create ? aws_guardduty_detector.this[0].finding_publishing_frequency : null
}
