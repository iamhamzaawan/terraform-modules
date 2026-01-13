# S3 Bucket Module

This module creates an AWS S3 bucket with configurable settings for security, encryption, versioning, logging, CORS, lifecycle rules, and bucket policies.

## Features

- Create S3 buckets with configurable settings
- Public access block settings
- Server-side encryption (AES256 or KMS)
- Versioning support
- Access logging configuration
- CORS rules
- Lifecycle rules
- Log delivery policies (ELB, Access Logs, Load Balancer)
- Deny insecure transport policy
- Tagging support

## Usage

### Basic Example

```hcl
module "s3_bucket" {
  source = "git::https://github.com/your-org/terraform-modules.git//modules/s3?ref=s3/v1.0.0"

  bucket = "my-app-bucket"

  tags = {
    Environment = "dev"
    Project     = "my-project"
  }
}
```

### With Encryption and Versioning

```hcl
module "s3_bucket" {
  source = "git::https://github.com/your-org/terraform-modules.git//modules/s3?ref=s3/v1.0.0"

  bucket = "my-app-bucket"

  server_side_encryption_configuration = {
    rule = {
      apply_server_side_encryption_by_default = {
        sse_algorithm = "AES256"
      }
    }
  }

  versioning = {
    enabled = true
  }

  tags = {
    Environment = "prod"
  }
}
```

### With Logging

```hcl
module "s3_bucket" {
  source = "git::https://github.com/your-org/terraform-modules.git//modules/s3?ref=s3/v1.0.0"

  bucket = "my-app-bucket"

  logging = {
    target_bucket = "logging-bucket"
    target_prefix = "s3/my-app-bucket/"
  }

  tags = {
    Environment = "prod"
  }
}
```

### With CORS

```hcl
module "s3_bucket" {
  source = "git::https://github.com/your-org/terraform-modules.git//modules/s3?ref=s3/v1.0.0"

  bucket = "my-app-bucket"

  cors_rule = [
    {
      allowed_methods = ["PUT", "GET"]
      allowed_origins = ["https://example.com"]
      allowed_headers = ["*"]
      max_age_seconds = 3000
    }
  ]

  tags = {
    Environment = "prod"
  }
}
```

### With Lifecycle Rules

```hcl
module "s3_bucket" {
  source = "git::https://github.com/your-org/terraform-modules.git//modules/s3?ref=s3/v1.0.0"

  bucket = "my-app-bucket"

  lifecycle_rule = [
    {
      id      = "remove_older_versions"
      enabled = true
      noncurrent_version_expiration = {
        days = 35
      }
    },
    {
      id      = "transition_to_ia"
      enabled = true
      transition = [
        {
          days          = 30
          storage_class = "STANDARD_IA"
        }
      ]
    }
  ]

  tags = {
    Environment = "prod"
  }
}
```

### With Log Delivery Policies

```hcl
module "s3_bucket" {
  source = "git::https://github.com/your-org/terraform-modules.git//modules/s3?ref=s3/v1.0.0"

  bucket = "logging-bucket"

  attach_elb_log_delivery_policy        = true
  attach_access_log_delivery_policy      = true
  attach_lb_log_delivery_policy          = true
  access_log_delivery_policy_source_accounts = ["123456789012"]

  attach_deny_insecure_transport_policy = true

  tags = {
    Environment = "prod"
  }
}
```

### With Custom Bucket Policy

```hcl
module "s3_bucket" {
  source = "git::https://github.com/your-org/terraform-modules.git//modules/s3?ref=s3/v1.0.0"

  bucket = "my-app-bucket"

  # Custom bucket policy statements
  # Note: Use module output or data source to reference bucket ARN in actual usage
  bucket_policy_statements = [
    {
      Sid    = "AllowCloudFrontAccess"
      Effect = "Allow"
      Principal = {
        Service = "cloudfront.amazonaws.com"
      }
      Action = [
        "s3:GetObject"
      ]
      Resource = "arn:aws:s3:::my-app-bucket/*"
      Condition = {
        StringEquals = {
          "AWS:SourceArn" = "arn:aws:cloudfront::123456789012:distribution/EDFDVBD632BHDS"
        }
      }
    }
  ]

  # Auto-generated policies (log delivery, deny insecure transport) will be combined with custom statements
  attach_deny_insecure_transport_policy = true

  tags = {
    Environment = "prod"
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
| [aws_s3_bucket.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/s3_bucket) | resource |
| [aws_s3_bucket_public_access_block.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/s3_bucket_public_access_block) | resource |
| [aws_s3_bucket_server_side_encryption_configuration.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/s3_bucket_server_side_encryption_configuration) | resource |
| [aws_s3_bucket_versioning.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/s3_bucket_versioning) | resource |
| [aws_s3_bucket_logging.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/s3_bucket_logging) | resource |
| [aws_s3_bucket_cors_configuration.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/s3_bucket_cors_configuration) | resource |
| [aws_s3_bucket_lifecycle_configuration.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/s3_bucket_lifecycle_configuration) | resource |
| [aws_s3_bucket_policy.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/s3_bucket_policy) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_create"></a> [create](#input\_create) | Whether to create the S3 bucket | `bool` | `true` | no |
| <a name="input_bucket"></a> [bucket](#input\_bucket) | Name of the S3 bucket | `string` | n/a | yes |
| <a name="input_block_public_acls"></a> [block\_public\_acls](#input\_block\_public\_acls) | Whether Amazon S3 should block public ACLs for this bucket | `bool` | `true` | no |
| <a name="input_block_public_policy"></a> [block\_public\_policy](#input\_block\_public\_policy) | Whether Amazon S3 should block public bucket policies for this bucket | `bool` | `true` | no |
| <a name="input_ignore_public_acls"></a> [ignore\_public\_acls](#input\_ignore\_public\_acls) | Whether Amazon S3 should ignore public ACLs for this bucket | `bool` | `true` | no |
| <a name="input_restrict_public_buckets"></a> [restrict\_public\_buckets](#input\_restrict\_public\_buckets) | Whether Amazon S3 should restrict public bucket policies for this bucket | `bool` | `true` | no |
| <a name="input_attach_deny_insecure_transport_policy"></a> [attach\_deny\_insecure\_transport\_policy](#input\_attach\_deny\_insecure\_transport\_policy) | Whether to attach a policy that denies insecure transport (HTTP) | `bool` | `false` | no |
| <a name="input_server_side_encryption_configuration"></a> [server\_side\_encryption\_configuration](#input\_server\_side\_encryption\_configuration) | Map containing server-side encryption configuration | `object` | See variables.tf | no |
| <a name="input_versioning"></a> [versioning](#input\_versioning) | Map containing versioning configuration | `object` | `{ enabled = false }` | no |
| <a name="input_logging"></a> [logging](#input\_logging) | Map containing access logging configuration | `object` | `null` | no |
| <a name="input_cors_rule"></a> [cors\_rule](#input\_cors\_rule) | List of maps containing CORS configuration | `list(object)` | `[]` | no |
| <a name="input_lifecycle_rule"></a> [lifecycle\_rule](#input\_lifecycle\_rule) | List of maps containing lifecycle configuration | `list(object)` | `[]` | no |
| <a name="input_attach_elb_log_delivery_policy"></a> [attach\_elb\_log\_delivery\_policy](#input\_attach\_elb\_log\_delivery\_policy) | Whether to attach ELB log delivery policy | `bool` | `false` | no |
| <a name="input_attach_access_log_delivery_policy"></a> [attach\_access\_log\_delivery\_policy](#input\_attach\_access\_log\_delivery\_policy) | Whether to attach access log delivery policy | `bool` | `false` | no |
| <a name="input_attach_lb_log_delivery_policy"></a> [attach\_lb\_log\_delivery\_policy](#input\_attach\_lb\_log\_delivery\_policy) | Whether to attach load balancer log delivery policy | `bool` | `false` | no |
| <a name="input_access_log_delivery_policy_source_accounts"></a> [access\_log\_delivery\_policy\_source\_accounts](#input\_access\_log\_delivery\_policy\_source\_accounts) | List of AWS account IDs allowed to deliver access logs | `list(string)` | `[]` | no |
| <a name="input_bucket_policy_statements"></a> [bucket\_policy\_statements](#input\_bucket\_policy\_statements) | List of IAM policy statements for the bucket policy. These will be combined with auto-generated policies (log delivery, deny insecure transport, etc.) | `list(object)` | `[]` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | Map of tags to assign to the bucket | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_s3_bucket_id"></a> [s3\_bucket\_id](#output\_s3\_bucket\_id) | The name of the bucket |
| <a name="output_s3_bucket_arn"></a> [s3\_bucket\_arn](#output\_s3\_bucket\_arn) | The ARN of the bucket |
| <a name="output_s3_bucket_bucket_domain_name"></a> [s3\_bucket\_bucket\_domain\_name](#output\_s3\_bucket\_bucket\_domain\_name) | The bucket domain name |
| <a name="output_s3_bucket_bucket_regional_domain_name"></a> [s3\_bucket\_bucket\_regional\_domain\_name](#output\_s3\_bucket\_bucket\_regional\_domain\_name) | The bucket region-specific domain name |
| <a name="output_s3_bucket_hosted_zone_id"></a> [s3\_bucket\_hosted\_zone\_id](#output\_s3\_bucket\_hosted\_zone\_id) | The Route 53 Hosted Zone ID for this bucket's region |
| <a name="output_s3_bucket_region"></a> [s3\_bucket\_region](#output\_s3\_bucket\_region) | The AWS region this bucket resides in |

## Examples

See the `examples/` directory for more usage examples.

