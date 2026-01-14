variable "create" {
  description = "Whether to create CloudFront distribution"
  type        = bool
  default     = true
}

variable "comment" {
  description = "Comment for the distribution"
  type        = string
  default     = null
}

variable "enabled" {
  description = "Whether the distribution is enabled"
  type        = bool
  default     = true
}

variable "is_ipv6_enabled" {
  description = "Whether IPv6 is enabled"
  type        = bool
  default     = true
}

variable "price_class" {
  description = "Price class for the distribution"
  type        = string
  default     = "PriceClass_All"
  validation {
    condition     = contains(["PriceClass_All", "PriceClass_200", "PriceClass_100"], var.price_class)
    error_message = "Price class must be one of: PriceClass_All, PriceClass_200, PriceClass_100"
  }
}

variable "retain_on_delete" {
  description = "Disables the distribution instead of deleting it when destroying the resource"
  type        = bool
  default     = false
}

variable "wait_for_deployment" {
  description = "Whether to wait for the distribution deployment to complete"
  type        = bool
  default     = true
}

variable "aliases" {
  description = "List of aliases (domain names) for the distribution"
  type        = list(string)
  default     = []
}

variable "default_root_object" {
  description = "Default root object for the distribution"
  type        = string
  default     = "index.html"
}

variable "origins" {
  description = "Map of origins for the distribution"
  type = map(object({
    domain_name              = string
    origin_id                = string
    origin_access_control_id = optional(string)
    origin_access_identity   = optional(string)
    origin_path              = optional(string)
    custom_origin_config = optional(object({
      http_port                = number
      https_port               = number
      origin_protocol_policy   = string
      origin_ssl_protocols     = list(string)
      origin_keepalive_timeout = optional(number)
      origin_read_timeout      = optional(number)
    }))
    custom_header = optional(list(object({
      name  = string
      value = string
    })), [])
  }))
  default = {}
}

variable "default_cache_behavior" {
  description = "Default cache behavior configuration"
  type = object({
    target_origin_id       = string
    viewer_protocol_policy = string
    allowed_methods        = list(string)
    cached_methods         = list(string)
    compress               = optional(bool, false)
    query_string           = optional(bool, false)
    headers                = optional(list(string), [])
    cookies_forward        = optional(string, "none") # none, whitelist, all
    cookies_whitelist_names = optional(list(string), [])
    min_ttl                = optional(number, 0)
    default_ttl            = optional(number, 86400)
    max_ttl                = optional(number, 31536000)
    forwarded_values = optional(object({
      query_string            = bool
      query_string_cache_keys = optional(list(string), [])
      headers                 = optional(list(string), [])
      cookies_forward         = string
      cookies_whitelist_names  = optional(list(string), [])
    }), null)
  })
  default = null
}

variable "ordered_cache_behavior" {
  description = "List of ordered cache behaviors"
  type = list(object({
    path_pattern           = string
    target_origin_id       = string
    viewer_protocol_policy = string
    allowed_methods        = list(string)
    cached_methods         = list(string)
    compress               = optional(bool, false)
    query_string           = optional(bool, false)
    headers                = optional(list(string), [])
    cookies_forward        = optional(string, "none")
    cookies_whitelist_names = optional(list(string), [])
    min_ttl                = optional(number, 0)
    default_ttl            = optional(number, 86400)
    max_ttl                = optional(number, 31536000)
  }))
  default = []
}

variable "viewer_certificate" {
  description = "Viewer certificate configuration"
  type = object({
    acm_certificate_arn      = optional(string)
    cloudfront_default_certificate = optional(bool, false)
    ssl_support_method       = optional(string, "sni-only")
    minimum_protocol_version = optional(string, "TLSv1.2_2021")
    iam_certificate_id       = optional(string)
  })
  default = {
    cloudfront_default_certificate = true
  }
}

variable "custom_error_response" {
  description = "List of custom error responses"
  type = list(object({
    error_code         = number
    response_code      = optional(number)
    response_page_path = optional(string)
    error_caching_min_ttl = optional(number, 300)
  }))
  default = []
}

variable "restrictions" {
  description = "Geographic restrictions"
  type = object({
    geo_restriction = object({
      restriction_type = string
      locations        = optional(list(string), [])
    })
  })
  default = null
}

variable "web_acl_id" {
  description = "AWS WAF web ACL ID"
  type        = string
  default     = null
}

variable "logging_config" {
  description = "Logging configuration"
  type = object({
    bucket          = string
    prefix          = optional(string)
    include_cookies = optional(bool, false)
  })
  default = null
}

variable "tags" {
  description = "Map of tags to assign to resources"
  type        = map(string)
  default     = {}
}
