# SNS Topic Module

This module creates an AWS SNS (Simple Notification Service) topic.

## Features

- Create standard or FIFO SNS topics
- KMS encryption support
- Custom delivery policies
- Custom topic policies
- Tagging support

## Usage

### Basic Example

```hcl
module "sns_topic" {
  source = "git::https://github.com/your-org/terraform-modules.git//modules/sns-topic?ref=sns-topic/v1.0.0"

  name = "notifications"
  
  tags = {
    Environment = "dev"
    Project     = "my-project"
  }
}
```

### FIFO Topic Example

```hcl
module "sns_topic" {
  source = "git::https://github.com/your-org/terraform-modules.git//modules/sns-topic?ref=sns-topic/v1.0.0"

  name                        = "notifications"
  fifo_topic                 = true
  content_based_deduplication = true
  
  tags = {
    Environment = "prod"
  }
}
```

### With KMS Encryption

```hcl
module "sns_topic" {
  source = "git::https://github.com/your-org/terraform-modules.git//modules/sns-topic?ref=sns-topic/v1.0.0"

  name             = "notifications"
  kms_master_key_id = "arn:aws:kms:us-east-1:123456789012:key/12345678-1234-1234-1234-123456789012"
  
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
| [aws_sns_topic.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/sns_topic) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_create"></a> [create](#input\_create) | Whether to create the SNS topic | `bool` | `true` | no |
| <a name="input_name"></a> [name](#input\_name) | Name of the SNS topic | `string` | n/a | yes |
| <a name="input_display_name"></a> [display\_name](#input\_display\_name) | Display name for the SNS topic | `string` | `null` | no |
| <a name="input_fifo_topic"></a> [fifo\_topic](#input\_fifo\_topic) | Whether to create a FIFO topic | `bool` | `false` | no |
| <a name="input_content_based_deduplication"></a> [content\_based\_deduplication](#input\_content\_based\_deduplication) | Enable content-based deduplication for FIFO topics | `bool` | `false` | no |
| <a name="input_kms_master_key_id"></a> [kms\_master\_key\_id](#input\_kms\_master\_key\_id) | KMS key ID for encryption. If not provided, uses default AWS managed key | `string` | `null` | no |
| <a name="input_delivery_policy"></a> [delivery\_policy](#input\_delivery\_policy) | JSON string of the delivery policy | `string` | `null` | no |
| <a name="input_policy"></a> [policy](#input\_policy) | JSON string of the topic policy | `string` | `null` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | Map of tags to assign to the SNS topic | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_topic_id"></a> [topic\_id](#output\_topic\_id) | SNS topic ID |
| <a name="output_topic_arn"></a> [topic\_arn](#output\_topic\_arn) | SNS topic ARN |
| <a name="output_topic_name"></a> [topic\_name](#output\_topic\_name) | SNS topic name |

