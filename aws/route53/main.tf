# Route53 Hosted Zone
resource "aws_route53_zone" "this" {
  count = local.create_zone ? 1 : 0

  name          = var.zone_name
  comment       = var.zone_comment
  force_destroy = var.force_destroy

  dynamic "vpc" {
    for_each = var.private_zone && var.vpc_id != null ? [1] : []
    content {
      vpc_id     = var.vpc_id
      vpc_region = var.vpc_region != null ? var.vpc_region : data.aws_region.current.name
    }
  }

  tags = var.tags
}

data "aws_region" "current" {}

# Route53 Records
resource "aws_route53_record" "this" {
  for_each = local.zone_id_value != null ? var.records : {}

  zone_id = local.zone_id_value
  name    = each.value.name
  type    = each.value.type
  ttl     = lookup(each.value, "ttl", null)
  records = lookup(each.value, "records", null)

  set_identifier = lookup(each.value, "set_identifier", null)
  allow_overwrite = lookup(each.value, "allow_overwrite", false)
  health_check_id = lookup(each.value, "health_check_id", null)

  dynamic "weighted_routing_policy" {
    for_each = lookup(each.value, "weighted_routing_policy", null) != null ? [each.value.weighted_routing_policy] : []
    content {
      weight = weighted_routing_policy.value.weight
    }
  }

  dynamic "geolocation_routing_policy" {
    for_each = lookup(each.value, "geolocation_routing_policy", null) != null ? [each.value.geolocation_routing_policy] : []
    content {
      continent   = lookup(geolocation_routing_policy.value, "continent", null)
      country     = lookup(geolocation_routing_policy.value, "country", null)
      subdivision = lookup(geolocation_routing_policy.value, "subdivision", null)
    }
  }

  dynamic "latency_routing_policy" {
    for_each = lookup(each.value, "latency_routing_policy", null) != null ? [each.value.latency_routing_policy] : []
    content {
      region = latency_routing_policy.value.region
    }
  }

  dynamic "failover_routing_policy" {
    for_each = lookup(each.value, "failover_routing_policy", null) != null ? [each.value.failover_routing_policy] : []
    content {
      type = failover_routing_policy.value.type
    }
  }

  multivalue_answer_routing_policy = lookup(each.value, "multivalue_answer_routing_policy", null)

  dynamic "alias" {
    for_each = lookup(each.value, "alias", null) != null ? [each.value.alias] : []
    content {
      name                   = alias.value.name
      zone_id                = alias.value.zone_id
      evaluate_target_health = lookup(alias.value, "evaluate_target_health", false)
    }
  }
}
