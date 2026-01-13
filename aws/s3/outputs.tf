output "s3_bucket_id" {
  description = "The name of the bucket"
  value       = var.create ? aws_s3_bucket.this[0].id : null
}

output "s3_bucket_arn" {
  description = "The ARN of the bucket"
  value       = var.create ? aws_s3_bucket.this[0].arn : null
}

output "s3_bucket_bucket_domain_name" {
  description = "The bucket domain name"
  value       = var.create ? aws_s3_bucket.this[0].bucket_domain_name : null
}

output "s3_bucket_bucket_regional_domain_name" {
  description = "The bucket region-specific domain name"
  value       = var.create ? aws_s3_bucket.this[0].bucket_regional_domain_name : null
}

output "s3_bucket_hosted_zone_id" {
  description = "The Route 53 Hosted Zone ID for this bucket's region"
  value       = var.create ? aws_s3_bucket.this[0].hosted_zone_id : null
}

output "s3_bucket_region" {
  description = "The AWS region this bucket resides in"
  value       = var.create ? aws_s3_bucket.this[0].region : null
}

