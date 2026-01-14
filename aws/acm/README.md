# ACM Certificate Module

This module manages AWS Certificate Manager (ACM) certificates with optional Route53 DNS validation.

## Features

- Create ACM certificates
- Support for subject alternative names (SANs)
- Automatic DNS validation via Route53
- Support for both DNS and EMAIL validation methods

## Usage

### Basic Example with DNS Validation

```hcl
module "acm_certificate" {
  source = "git::https://github.com/your-org/terraform-modules.git//aws/acm?ref=acm/v1.0.0"

  domain_name               = "example.com"
  subject_alternative_names  = ["*.example.com"]
  zone_id                   = module.route53_zone.zone_id

  tags = {
    Environment = "production"
  }
}
```

### Certificate with Multiple SANs

```hcl
module "acm_certificate" {
  source = "git::https://github.com/your-org/terraform-modules.git//aws/acm?ref=acm/v1.0.0"

  domain_name = "example.com"
  subject_alternative_names = [
    "*.example.com",
    "api.example.com",
    "www.example.com"
  ]
  zone_id = "Z1234567890ABC"

  tags = {
    Environment = "production"
  }
}
```

### Certificate without Automatic Validation

```hcl
module "acm_certificate" {
  source = "git::https://github.com/your-org/terraform-modules.git//aws/acm?ref=acm/v1.0.0"

  domain_name              = "example.com"
  create_validation_records = false

  tags = {
    Environment = "production"
  }
}
```

### Using Certificate Validation Status

```hcl
module "acm_certificate" {
  source = "git::https://github.com/your-org/terraform-modules.git//aws/acm?ref=acm/v1.0.0"

  domain_name = "example.com"
  zone_id     = module.route53_zone.zone_id
}

# Use the validated certificate ARN
resource "aws_cloudfront_distribution" "example" {
  # ... other configuration ...

  viewer_certificate {
    acm_certificate_arn      = module.acm_certificate.certificate_validation_status == "Success" ? module.acm_certificate.certificate_arn : null
    ssl_support_method       = "sni-only"
    minimum_protocol_version = "TLSv1.2_2021"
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
| [aws_acm_certificate.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/acm_certificate) | resource |
| [aws_route53_record.validation](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/route53_record) | resource |
| [aws_acm_certificate_validation.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/acm_certificate_validation) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_create"></a> [create](#input\_create) | Whether to create the ACM certificate | `bool` | `true` | no |
| <a name="input_domain_name"></a> [domain_name](#input\_domain_name) | Certificate domain name | `string` | n/a | yes |
| <a name="input_subject_alternative_names"></a> [subject_alternative_names](#input\_subject_alternative_names) | List of subject alternative names (SANs) | `list(string)` | `[]` | no |
| <a name="input_validation_method"></a> [validation_method](#input\_validation_method) | Validation method (DNS or EMAIL) | `string` | `"DNS"` | no |
| <a name="input_create_validation_records"></a> [create_validation_records](#input\_create_validation_records) | Whether to create Route53 validation records | `bool` | `true` | no |
| <a name="input_zone_id"></a> [zone_id](#input\_zone_id) | Route53 zone ID for DNS validation records | `string` | `null` | no |
| <a name="input_validation_record_ttl"></a> [validation_record_ttl](#input\_validation_record_ttl) | TTL for validation records | `number` | `60` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | Map of tags to assign to resources | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_certificate_id"></a> [certificate_id](#output\_certificate_id) | ACM certificate ID |
| <a name="output_certificate_arn"></a> [certificate_arn](#output\_certificate_arn) | ACM certificate ARN |
| <a name="output_certificate_domain_name"></a> [certificate_domain_name](#output\_certificate_domain_name) | ACM certificate domain name |
| <a name="output_certificate_domain_validation_options"></a> [certificate_domain_validation_options](#output\_certificate_domain_validation_options) | ACM certificate domain validation options |
| <a name="output_certificate_status"></a> [certificate_status](#output\_certificate_status) | ACM certificate status |
| <a name="output_certificate_validation_status"></a> [certificate_validation_status](#output\_certificate_validation_status) | ACM certificate validation status (if validation resource is created) |
| <a name="output_validation_record_fqdns"></a> [validation_record_fqdns](#output\_validation_record_fqdns) | FQDNs of validation records |
