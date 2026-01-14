# Route53 Module

This module manages Route53 hosted zones and records.

## Features

- Create public or private hosted zones
- Support for multiple record types (A, AAAA, CNAME, MX, TXT, etc.)
- Support for routing policies (weighted, geolocation, latency, failover, multivalue)
- Support for alias records
- Support for health checks

## Usage

### Basic Example - Public Zone with A Record

```hcl
module "route53_zone" {
  source = "git::https://github.com/your-org/terraform-modules.git//aws/route53?ref=route53/v1.0.0"

  zone_name = "example.com"
  zone_comment = "Example domain"

  records = {
    www = {
      name    = "www.example.com"
      type    = "A"
      ttl     = 300
      records = ["192.0.2.1"]
    }
  }

  tags = {
    Environment = "production"
  }
}
```

### Private Zone Example

```hcl
module "route53_private_zone" {
  source = "git::https://github.com/your-org/terraform-modules.git//aws/route53?ref=route53/v1.0.0"

  zone_name   = "internal.example.com"
  zone_comment = "Internal domain"
  private_zone = true
  vpc_id      = module.vpc.vpc_id

  records = {
    api = {
      name = "api.internal.example.com"
      type = "A"
      alias = {
        name                   = module.alb.dns_name
        zone_id                = module.alb.zone_id
        evaluate_target_health = true
      }
    }
  }

  tags = {
    Environment = "production"
  }
}
```

### Using Existing Zone

```hcl
module "route53_records" {
  source = "git::https://github.com/your-org/terraform-modules.git//aws/route53?ref=route53/v1.0.0"

  zone_id = "Z1234567890ABC"

  records = {
    www = {
      name    = "www.example.com"
      type    = "A"
      ttl     = 300
      records = ["192.0.2.1"]
    }
  }
}
```

### Weighted Routing Policy

```hcl
module "route53_weighted" {
  source = "git::https://github.com/your-org/terraform-modules.git//aws/route53?ref=route53/v1.0.0"

  zone_id = "Z1234567890ABC"

  records = {
    primary = {
      name    = "app.example.com"
      type    = "A"
      set_identifier = "primary"
      weighted_routing_policy = {
        weight = 80
      }
      records = ["192.0.2.1"]
    }
    secondary = {
      name    = "app.example.com"
      type    = "A"
      set_identifier = "secondary"
      weighted_routing_policy = {
        weight = 20
      }
      records = ["192.0.2.2"]
    }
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
| [aws_route53_zone.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/route53_zone) | resource |
| [aws_route53_record.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/route53_record) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_create"></a> [create](#input\_create) | Whether to create Route53 resources | `bool` | `true` | no |
| <a name="input_zone_name"></a> [zone_name](#input\_zone_name) | Name of the hosted zone | `string` | `null` | no |
| <a name="input_zone_id"></a> [zone_id](#input\_zone_id) | ID of an existing hosted zone (if not creating one) | `string` | `null` | no |
| <a name="input_zone_comment"></a> [zone_comment](#input\_zone_comment) | Comment for the hosted zone | `string` | `null` | no |
| <a name="input_force_destroy"></a> [force_destroy](#input\_force_destroy) | Whether to force destroy the hosted zone | `bool` | `false` | no |
| <a name="input_private_zone"></a> [private_zone](#input\_private_zone) | Whether this is a private hosted zone | `bool` | `false` | no |
| <a name="input_vpc_id"></a> [vpc_id](#input\_vpc_id) | VPC ID for private hosted zone | `string` | `null` | no |
| <a name="input_vpc_region"></a> [vpc_region](#input\_vpc_region) | Region of the VPC for private hosted zone | `string` | `null` | no |
| <a name="input_records"></a> [records](#input\_records) | Map of Route53 records to create | `map(object)` | `{}` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | Map of tags to assign to resources | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_zone_id"></a> [zone_id](#output\_zone_id) | Route53 hosted zone ID |
| <a name="output_zone_name"></a> [zone_name](#output\_zone_name) | Route53 hosted zone name |
| <a name="output_zone_name_servers"></a> [zone_name_servers](#output\_zone_name_servers) | Route53 hosted zone name servers |
| <a name="output_zone_arn"></a> [zone_arn](#output\_zone_arn) | Route53 hosted zone ARN |
| <a name="output_record_ids"></a> [record_ids](#output\_record_ids) | Map of Route53 record IDs |
| <a name="output_record_fqdns"></a> [record_fqdns](#output\_record_fqdns) | Map of Route53 record FQDNs |
