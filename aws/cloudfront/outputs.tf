output "distribution_id" {
  description = "CloudFront distribution ID"
  value       = var.create ? aws_cloudfront_distribution.this[0].id : null
}

output "distribution_arn" {
  description = "CloudFront distribution ARN"
  value       = var.create ? aws_cloudfront_distribution.this[0].arn : null
}

output "distribution_domain_name" {
  description = "CloudFront distribution domain name"
  value       = var.create ? aws_cloudfront_distribution.this[0].domain_name : null
}

output "distribution_hosted_zone_id" {
  description = "CloudFront distribution hosted zone ID"
  value       = var.create ? aws_cloudfront_distribution.this[0].hosted_zone_id : null
}

output "distribution_status" {
  description = "CloudFront distribution status"
  value       = var.create ? aws_cloudfront_distribution.this[0].status : null
}

output "origin_access_control_ids" {
  description = "Map of origin access control IDs"
  value       = var.create ? { for k, v in aws_cloudfront_origin_access_control.this : k => v.id } : {}
}
