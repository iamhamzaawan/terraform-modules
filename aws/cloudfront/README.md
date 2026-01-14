# CloudFront Module

This module manages AWS CloudFront distributions with support for S3 origins, custom origins, cache behaviors, and SSL certificates.

## Features

- Create CloudFront distributions
- Support for S3 and custom origins
- Origin Access Control (OAC) for S3
- Multiple cache behaviors
- SSL/TLS certificate support (ACM)
- Custom error responses
- Geographic restrictions
- WAF integration
- Logging configuration

## Usage

### Basic Example with S3 Origin

```hcl
module "cloudfront" {
  source = "git::https://github.com/your-org/terraform-modules.git//aws/cloudfront?ref=cloudfront/v1.0.0"

  comment = "My CloudFront distribution"

  origins = {
    s3 = {
      domain_name = module.s3_bucket.s3_bucket_bucket_domain_name
      origin_id   = "s3-origin"
    }
  }

  default_cache_behavior = {
    target_origin_id       = "s3-origin"
    viewer_protocol_policy = "redirect-to-https"
    allowed_methods        = ["GET", "HEAD"]
    cached_methods         = ["GET", "HEAD"]
    compress               = true
    query_string           = false
  }

  viewer_certificate = {
    acm_certificate_arn      = module.acm_certificate.certificate_arn
    ssl_support_method       = "sni-only"
    minimum_protocol_version = "TLSv1.2_2021"
  }

  aliases = ["cdn.example.com"]

  tags = {
    Environment = "production"
  }
}
```

### CloudFront with Origin Access Control

```hcl
resource "aws_cloudfront_origin_access_control" "s3" {
  name                              = "s3-oac"
  description                       = "OAC for S3 bucket"
  origin_access_control_origin_type = "s3"
  signing_behavior                  = "always"
  signing_protocol                  = "sigv4"
}

module "cloudfront" {
  source = "git::https://github.com/your-org/terraform-modules.git//aws/cloudfront?ref=cloudfront/v1.0.0"

  origins = {
    s3 = {
      domain_name              = module.s3_bucket.s3_bucket_bucket_domain_name
      origin_id                = "s3-origin"
      origin_access_control_id = aws_cloudfront_origin_access_control.s3.id
    }
  }

  default_cache_behavior = {
    target_origin_id       = "s3-origin"
    viewer_protocol_policy = "redirect-to-https"
    allowed_methods        = ["GET", "HEAD", "OPTIONS"]
    cached_methods         = ["GET", "HEAD"]
  }

  tags = {
    Environment = "production"
  }
}
```

### CloudFront with Custom Origin

```hcl
module "cloudfront" {
  source = "git::https://github.com/your-org/terraform-modules.git//aws/cloudfront?ref=cloudfront/v1.0.0"

  origins = {
    api = {
      domain_name = "api.example.com"
      origin_id   = "api-origin"
      custom_origin_config = {
        http_port              = 80
        https_port             = 443
        origin_protocol_policy = "https-only"
        origin_ssl_protocols   = ["TLSv1.2"]
      }
    }
  }

  default_cache_behavior = {
    target_origin_id       = "api-origin"
    viewer_protocol_policy = "redirect-to-https"
    allowed_methods        = ["GET", "HEAD", "OPTIONS", "PUT", "POST", "PATCH", "DELETE"]
    cached_methods         = ["GET", "HEAD"]
    query_string           = true
    headers                = ["Authorization"]
  }

  tags = {
    Environment = "production"
  }
}
```

### CloudFront with Multiple Cache Behaviors

```hcl
module "cloudfront" {
  source = "git::https://github.com/your-org/terraform-modules.git//aws/cloudfront?ref=cloudfront/v1.0.0"

  origins = {
    s3 = {
      domain_name = module.s3_bucket.s3_bucket_bucket_domain_name
      origin_id   = "s3-origin"
    }
  }

  default_cache_behavior = {
    target_origin_id       = "s3-origin"
    viewer_protocol_policy = "redirect-to-https"
    allowed_methods        = ["GET", "HEAD"]
    cached_methods         = ["GET", "HEAD"]
  }

  ordered_cache_behavior = [
    {
      path_pattern           = "/api/*"
      target_origin_id       = "api-origin"
      viewer_protocol_policy = "redirect-to-https"
      allowed_methods        = ["GET", "HEAD", "OPTIONS", "PUT", "POST", "PATCH", "DELETE"]
      cached_methods         = ["GET", "HEAD"]
      query_string           = true
    }
  ]

  tags = {
    Environment = "production"
  }
}
```

## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.7.5 |
| <a name="requirement_aws"></a> [aws](#requirement\_aws) | >= 4.0.0 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_aws"></a> [aws](#provider\_aws) | >= 4.0.0 |

## Resources

| Name | Type |
|------|------|
| [aws_cloudfront_distribution.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/cloudfront_distribution) | resource |
| [aws_cloudfront_origin_access_control.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/cloudfront_origin_access_control) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_create"></a> [create](#input\_create) | Whether to create CloudFront distribution | `bool` | `true` | no |
| <a name="input_origins"></a> [origins](#input\_origins) | Map of origins for the distribution | `map(object)` | `{}` | no |
| <a name="input_default_cache_behavior"></a> [default_cache_behavior](#input\_default_cache_behavior) | Default cache behavior configuration | `object` | `null` | no |
| <a name="input_aliases"></a> [aliases](#input\_aliases) | List of aliases (domain names) for the distribution | `list(string)` | `[]` | no |
| <a name="input_viewer_certificate"></a> [viewer_certificate](#input\_viewer_certificate) | Viewer certificate configuration | `object` | `{}` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | Map of tags to assign to resources | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_distribution_id"></a> [distribution_id](#output\_distribution_id) | CloudFront distribution ID |
| <a name="output_distribution_arn"></a> [distribution_arn](#output\_distribution_arn) | CloudFront distribution ARN |
| <a name="output_distribution_domain_name"></a> [distribution_domain_name](#output\_distribution_domain_name) | CloudFront distribution domain name |
| <a name="output_distribution_hosted_zone_id"></a> [distribution_hosted_zone_id](#output\_distribution_hosted_zone_id) | CloudFront distribution hosted zone ID |
