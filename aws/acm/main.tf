# ACM Certificate
resource "aws_acm_certificate" "this" {
  count = local.create_count

  domain_name               = var.domain_name
  validation_method         = var.validation_method
  subject_alternative_names = var.subject_alternative_names

  tags = var.tags

  lifecycle {
    create_before_destroy = true
  }
}

# Route53 Validation Records
resource "aws_route53_record" "validation" {
  for_each = local.create_validation_records ? local.domain_validation_options : {}

  allow_overwrite = true
  name            = each.value.name
  records         = [each.value.record]
  ttl             = var.validation_record_ttl
  type            = each.value.type
  zone_id         = var.zone_id
}

# Wait for certificate validation
resource "aws_acm_certificate_validation" "this" {
  count = local.create_count && var.create_validation_records && var.validation_method == "DNS" && var.zone_id != null ? 1 : 0

  certificate_arn         = aws_acm_certificate.this[0].arn
  validation_record_fqdns = [for record in aws_route53_record.validation : record.fqdn]
}
