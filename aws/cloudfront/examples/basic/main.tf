module "cloudfront" {
  source = "../../"

  comment = "My CloudFront distribution"

  origins = {
    s3 = {
      domain_name = "my-bucket.s3.amazonaws.com"
      origin_id   = "s3-origin"
    }
  }

  default_cache_behavior = {
    target_origin_id       = "s3-origin"
    viewer_protocol_policy = "redirect-to-https"
    allowed_methods        = ["GET", "HEAD"]
    cached_methods         = ["GET", "HEAD"]
    compress               = true
  }

  viewer_certificate = {
    cloudfront_default_certificate = true
  }

  tags = {
    Environment = "production"
  }
}
