# CloudTrail Module

This module manages AWS CloudTrail with S3 bucket, CloudWatch Logs, and IAM role configuration.

## Features

- Create CloudTrail trails (single or multi-region)
- Automatic S3 bucket creation with proper bucket policy
- CloudWatch Logs integration
- IAM role creation for CloudWatch Logs
- Event selectors
- Insight selectors
- KMS encryption support

## Usage

### Basic Example

```hcl
module "cloudtrail" {
  source = "git::https://github.com/your-org/terraform-modules.git//aws/cloudtrail?ref=cloudtrail/v1.0.0"

  name            = "audit-trail"
  s3_bucket_name  = "my-cloudtrail-logs"

  tags = {
    Environment = "production"
  }
}
```

### CloudTrail with Existing S3 Bucket

```hcl
module "cloudtrail" {
  source = "git::https://github.com/your-org/terraform-modules.git//aws/cloudtrail?ref=cloudtrail/v1.0.0"

  name          = "audit-trail"
  s3_bucket_arn = "arn:aws:s3:::existing-cloudtrail-bucket"

  tags = {
    Environment = "production"
  }
}
```

### CloudTrail with CloudWatch Logs

```hcl
module "cloudtrail" {
  source = "git::https://github.com/your-org/terraform-modules.git//aws/cloudtrail?ref=cloudtrail/v1.0.0"

  name            = "audit-trail"
  s3_bucket_name  = "my-cloudtrail-logs"
  cloud_watch_logs_group_name = "CloudTrail/AuditTrail"

  tags = {
    Environment = "production"
  }
}
```

### CloudTrail with Event Selectors

```hcl
module "cloudtrail" {
  source = "git::https://github.com/your-org/terraform-modules.git//aws/cloudtrail?ref=cloudtrail/v1.0.0"

  name           = "audit-trail"
  s3_bucket_name = "my-cloudtrail-logs"

  event_selector = [
    {
      read_write_type          = "All"
      include_management_events = true
      data_resource = [
        {
          type   = "AWS::S3::Object"
          values = ["arn:aws:s3:::my-bucket/*"]
        }
      ]
    }
  ]

  tags = {
    Environment = "production"
  }
}
```

### CloudTrail with KMS Encryption

```hcl
module "cloudtrail" {
  source = "git::https://github.com/your-org/terraform-modules.git//aws/cloudtrail?ref=cloudtrail/v1.0.0"

  name            = "audit-trail"
  s3_bucket_name  = "my-cloudtrail-logs"
  kms_key_id      = module.kms_key.key_arn

  tags = {
    Environment = "production"
  }
}
```

### CloudTrail with S3 Bucket Logging

```hcl
module "cloudtrail" {
  source = "git::https://github.com/your-org/terraform-modules.git//aws/cloudtrail?ref=cloudtrail/v1.0.0"

  name            = "audit-trail"
  s3_bucket_name  = "my-cloudtrail-logs"
  s3_bucket_logging_target_bucket = module.logging_bucket.s3_bucket_id
  s3_bucket_logging_target_prefix  = "s3/cloudtrail/"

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
| [aws_cloudtrail.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/cloudtrail) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_create"></a> [create](#input\_create) | Whether to create CloudTrail resources | `bool` | `true` | no |
| <a name="input_name"></a> [name](#input\_name) | Name of the CloudTrail | `string` | n/a | yes |
| <a name="input_s3_bucket_name"></a> [s3_bucket_name](#input\_s3_bucket_name) | Name of the S3 bucket for CloudTrail logs | `string` | `null` | no |
| <a name="input_s3_bucket_arn"></a> [s3_bucket_arn](#input\_s3_bucket_arn) | ARN of an existing S3 bucket for CloudTrail logs | `string` | `null` | no |
| <a name="input_is_multi_region_trail"></a> [is_multi_region_trail](#input\_is_multi_region_trail) | Whether to create a multi-region trail | `bool` | `true` | no |
| <a name="input_include_global_service_events"></a> [include_global_service_events](#input\_include_global_service_events) | Whether to include global service events | `bool` | `true` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | Map of tags to assign to resources | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_cloudtrail_id"></a> [cloudtrail_id](#output\_cloudtrail_id) | CloudTrail ID |
| <a name="output_cloudtrail_arn"></a> [cloudtrail_arn](#output\_cloudtrail_arn) | CloudTrail ARN |
| <a name="output_s3_bucket_id"></a> [s3_bucket_id](#output\_s3_bucket_id) | S3 bucket ID for CloudTrail logs |
| <a name="output_cloudwatch_logs_group_name"></a> [cloudwatch_logs_group_name](#output\_cloudwatch_logs_group_name) | CloudWatch log group name (if created) |
