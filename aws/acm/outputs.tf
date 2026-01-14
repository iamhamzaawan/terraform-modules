output "certificate_id" {
  description = "ACM certificate ID"
  value       = var.create ? aws_acm_certificate.this[0].id : null
}

output "certificate_arn" {
  description = "ACM certificate ARN"
  value       = var.create ? aws_acm_certificate.this[0].arn : null
}

output "certificate_domain_name" {
  description = "ACM certificate domain name"
  value       = var.create ? aws_acm_certificate.this[0].domain_name : null
}

output "certificate_domain_validation_options" {
  description = "ACM certificate domain validation options"
  value       = var.create ? aws_acm_certificate.this[0].domain_validation_options : []
}

output "certificate_status" {
  description = "ACM certificate status"
  value       = var.create ? aws_acm_certificate.this[0].status : null
}

output "certificate_validation_status" {
  description = "ACM certificate validation status (if validation resource is created)"
  value       = var.create && var.create_validation_records && var.validation_method == "DNS" && var.zone_id != null ? aws_acm_certificate_validation.this[0].status : null
}

output "validation_record_fqdns" {
  description = "FQDNs of validation records"
  value       = local.create_validation_records ? { for k, v in aws_route53_record.validation : k => v.fqdn } : {}
}
