module "cloudfront" {
  source = "../../"

  comment = "API CloudFront distribution"

  origins = {
    api = {
      domain_name = "api.example.com"
      origin_id   = "api-origin"
      custom_origin_config = {
        http_port              = 80
        https_port             = 443
        origin_protocol_policy  = "https-only"
        origin_ssl_protocols    = ["TLSv1.2"]
      }
    }
  }

  default_cache_behavior = {
    target_origin_id       = "api-origin"
    viewer_protocol_policy  = "redirect-to-https"
    allowed_methods         = ["GET", "HEAD", "OPTIONS", "PUT", "POST", "PATCH", "DELETE"]
    cached_methods          = ["GET", "HEAD"]
    query_string            = true
    headers                 = ["Authorization"]
  }

  aliases = ["api.example.com"]

  viewer_certificate = {
    acm_certificate_arn      = "arn:aws:acm:us-east-1:123456789012:certificate/12345678-1234-1234-1234-123456789012"
    ssl_support_method       = "sni-only"
    minimum_protocol_version = "TLSv1.2_2021"
  }

  tags = {
    Environment = "production"
  }
}
