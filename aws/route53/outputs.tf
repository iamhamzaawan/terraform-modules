output "zone_id" {
  description = "Route53 hosted zone ID"
  value       = local.create_zone ? aws_route53_zone.this[0].zone_id : (local.use_existing_zone ? var.zone_id : null)
}

output "zone_name" {
  description = "Route53 hosted zone name"
  value       = local.create_zone ? aws_route53_zone.this[0].name : null
}

output "zone_name_servers" {
  description = "Route53 hosted zone name servers"
  value       = local.create_zone ? aws_route53_zone.this[0].name_servers : null
}

output "zone_arn" {
  description = "Route53 hosted zone ARN"
  value       = local.create_zone ? aws_route53_zone.this[0].arn : null
}

output "record_ids" {
  description = "Map of Route53 record IDs"
  value       = { for k, v in aws_route53_record.this : k => v.id }
}

output "record_fqdns" {
  description = "Map of Route53 record FQDNs"
  value       = { for k, v in aws_route53_record.this : k => v.fqdn }
}
