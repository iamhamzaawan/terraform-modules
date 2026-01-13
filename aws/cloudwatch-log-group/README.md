# CloudWatch Log Group Module

This module creates an AWS CloudWatch Log Group with configurable retention and encryption settings.

## Features

- Create CloudWatch log groups
- Configurable retention period
- KMS encryption support
- Tagging support

## Usage

### Basic Example

```hcl
module "log_group" {
  source = "git::https://github.com/your-org/terraform-modules.git//modules/cloudwatch-log-group?ref=cloudwatch-log-group/v1.0.0"

  name              = "my-app-logs"
  retention_in_days = 30

  tags = {
    Environment = "dev"
    Project     = "my-project"
  }
}
```

### With KMS Encryption

```hcl
module "log_group" {
  source = "git::https://github.com/your-org/terraform-modules.git//modules/cloudwatch-log-group?ref=cloudwatch-log-group/v1.0.0"

  name              = "my-app-logs"
  retention_in_days = 90
  kms_key_id        = "arn:aws:kms:us-east-1:123456789012:key/12345678-1234-1234-1234-123456789012"

  tags = {
    Environment = "prod"
  }
}
```

### Without Retention (Never Expire)

```hcl
module "log_group" {
  source = "git::https://github.com/your-org/terraform-modules.git//modules/cloudwatch-log-group?ref=cloudwatch-log-group/v1.0.0"

  name = "my-app-logs"
  # retention_in_days = null (default) - logs never expire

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
| [aws_cloudwatch_log_group.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/cloudwatch_log_group) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_create"></a> [create](#input\_create) | Whether to create the CloudWatch log group | `bool` | `true` | no |
| <a name="input_name"></a> [name](#input\_name) | Name of the CloudWatch log group | `string` | n/a | yes |
| <a name="input_retention_in_days"></a> [retention\_in\_days](#input\_retention\_in\_days) | Number of days to retain log events. Valid values: 1, 3, 5, 7, 14, 30, 60, 90, 120, 150, 180, 365, 400, 545, 731, 1827, 3653, or 0 (never expire) | `number` | `null` | no |
| <a name="input_kms_key_id"></a> [kms\_key\_id](#input\_kms\_key\_id) | The ARN of the KMS Key to use when encrypting log data | `string` | `null` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | Map of tags to assign to the log group | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_cloudwatch_log_group_name"></a> [cloudwatch\_log\_group\_name](#output\_cloudwatch\_log\_group\_name) | Name of the CloudWatch log group |
| <a name="output_cloudwatch_log_group_arn"></a> [cloudwatch\_log\_group\_arn](#output\_cloudwatch\_log\_group\_arn) | ARN of the CloudWatch log group |

## Examples

See the `examples/` directory for more usage examples.

