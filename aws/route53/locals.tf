locals {
  create_count = var.create ? 1 : 0
  create_zone  = var.create && var.zone_name != null
  use_existing_zone = var.create && var.zone_id != null
  zone_id_value = local.create_zone ? aws_route53_zone.this[0].zone_id : (local.use_existing_zone ? var.zone_id : null)
}
