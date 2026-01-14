locals {
  create_count = var.create ? 1 : 0
  domain_validation_options = var.create && var.validation_method == "DNS" ? {
    for dvo in aws_acm_certificate.this[0].domain_validation_options : dvo.domain_name => {
      name   = dvo.resource_record_name
      record = dvo.resource_record_value
      type   = dvo.resource_record_type
    }
  } : {}
  create_validation_records = var.create && var.create_validation_records && var.validation_method == "DNS" && var.zone_id != null
}
