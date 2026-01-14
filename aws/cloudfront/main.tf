# CloudFront Distribution
resource "aws_cloudfront_distribution" "this" {
  count = local.create_count

  comment             = var.comment
  enabled             = var.enabled
  is_ipv6_enabled     = var.is_ipv6_enabled
  price_class         = var.price_class
  retain_on_delete    = var.retain_on_delete
  wait_for_deployment = var.wait_for_deployment
  aliases             = var.aliases
  default_root_object = var.default_root_object
  web_acl_id          = var.web_acl_id

  dynamic "origin" {
    for_each = var.origins
    content {
      domain_name              = origin.value.domain_name
      origin_id                = origin.value.origin_id
      origin_access_control_id = lookup(origin.value, "origin_access_control_id", null)
      origin_access_identity   = lookup(origin.value, "origin_access_identity", null)
      origin_path              = lookup(origin.value, "origin_path", null)

      dynamic "custom_origin_config" {
        for_each = lookup(origin.value, "custom_origin_config", null) != null ? [origin.value.custom_origin_config] : []
        content {
          http_port                = custom_origin_config.value.http_port
          https_port               = custom_origin_config.value.https_port
          origin_protocol_policy   = custom_origin_config.value.origin_protocol_policy
          origin_ssl_protocols     = custom_origin_config.value.origin_ssl_protocols
          origin_keepalive_timeout = lookup(custom_origin_config.value, "origin_keepalive_timeout", null)
          origin_read_timeout      = lookup(custom_origin_config.value, "origin_read_timeout", null)
        }
      }

      dynamic "custom_header" {
        for_each = lookup(origin.value, "custom_header", [])
        content {
          name  = custom_header.value.name
          value = custom_header.value.value
        }
      }
    }
  }

  dynamic "default_cache_behavior" {
    for_each = var.default_cache_behavior != null ? [var.default_cache_behavior] : []
    content {
      target_origin_id       = default_cache_behavior.value.target_origin_id
      viewer_protocol_policy = default_cache_behavior.value.viewer_protocol_policy
      allowed_methods        = default_cache_behavior.value.allowed_methods
      cached_methods         = default_cache_behavior.value.cached_methods
      compress               = lookup(default_cache_behavior.value, "compress", false)
      query_string           = lookup(default_cache_behavior.value, "query_string", false)
      headers                = lookup(default_cache_behavior.value, "headers", [])

      min_ttl     = lookup(default_cache_behavior.value, "min_ttl", 0)
      default_ttl = lookup(default_cache_behavior.value, "default_ttl", 86400)
      max_ttl     = lookup(default_cache_behavior.value, "max_ttl", 31536000)

      dynamic "forwarded_values" {
        for_each = lookup(default_cache_behavior.value, "forwarded_values", null) != null ? [default_cache_behavior.value.forwarded_values] : []
        content {
          query_string            = forwarded_values.value.query_string
          query_string_cache_keys = lookup(forwarded_values.value, "query_string_cache_keys", [])
          headers                 = lookup(forwarded_values.value, "headers", [])
          cookies_forward         = forwarded_values.value.cookies_forward
          cookies_whitelist_names  = lookup(forwarded_values.value, "cookies_whitelist_names", [])
        }
      }
    }
  }

  dynamic "ordered_cache_behavior" {
    for_each = var.ordered_cache_behavior
    content {
      path_pattern           = ordered_cache_behavior.value.path_pattern
      target_origin_id       = ordered_cache_behavior.value.target_origin_id
      viewer_protocol_policy = ordered_cache_behavior.value.viewer_protocol_policy
      allowed_methods        = ordered_cache_behavior.value.allowed_methods
      cached_methods         = ordered_cache_behavior.value.cached_methods
      compress               = lookup(ordered_cache_behavior.value, "compress", false)
      query_string           = lookup(ordered_cache_behavior.value, "query_string", false)
      headers                = lookup(ordered_cache_behavior.value, "headers", [])

      min_ttl     = lookup(ordered_cache_behavior.value, "min_ttl", 0)
      default_ttl = lookup(ordered_cache_behavior.value, "default_ttl", 86400)
      max_ttl     = lookup(ordered_cache_behavior.value, "max_ttl", 31536000)
    }
  }

  dynamic "viewer_certificate" {
    for_each = [var.viewer_certificate]
    content {
      acm_certificate_arn      = lookup(viewer_certificate.value, "acm_certificate_arn", null)
      cloudfront_default_certificate = lookup(viewer_certificate.value, "cloudfront_default_certificate", false)
      ssl_support_method       = lookup(viewer_certificate.value, "ssl_support_method", "sni-only")
      minimum_protocol_version = lookup(viewer_certificate.value, "minimum_protocol_version", "TLSv1.2_2021")
      iam_certificate_id       = lookup(viewer_certificate.value, "iam_certificate_id", null)
    }
  }

  dynamic "custom_error_response" {
    for_each = var.custom_error_response
    content {
      error_code         = custom_error_response.value.error_code
      response_code      = lookup(custom_error_response.value, "response_code", null)
      response_page_path = lookup(custom_error_response.value, "response_page_path", null)
      error_caching_min_ttl = lookup(custom_error_response.value, "error_caching_min_ttl", 300)
    }
  }

  dynamic "restrictions" {
    for_each = var.restrictions != null ? [var.restrictions] : []
    content {
      dynamic "geo_restriction" {
        for_each = [restrictions.value.geo_restriction]
        content {
          restriction_type = geo_restriction.value.restriction_type
          locations        = lookup(geo_restriction.value, "locations", [])
        }
      }
    }
  }

  dynamic "logging_config" {
    for_each = var.logging_config != null ? [var.logging_config] : []
    content {
      bucket          = logging_config.value.bucket
      prefix          = lookup(logging_config.value, "prefix", null)
      include_cookies = lookup(logging_config.value, "include_cookies", false)
    }
  }

  tags = var.tags
}

# Origin Access Control (for S3)
resource "aws_cloudfront_origin_access_control" "this" {
  for_each = var.create ? {
    for k, v in var.origins : k => v
    if lookup(v, "origin_access_control_id", null) == null && lookup(v, "origin_access_identity", null) == null
  } : {}

  name                              = "${each.value.origin_id}-oac"
  description                       = "Origin Access Control for ${each.value.origin_id}"
  origin_access_control_origin_type = "s3"
  signing_behavior                  = "always"
  signing_protocol                  = "sigv4"
}
