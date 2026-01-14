# SSM Parameter Module

This module creates an AWS Systems Manager (SSM) Parameter Store parameter.

## Features

- Create SSM parameters with different types (String, StringList, SecureString)
- Support for KMS encryption for SecureString parameters
- Support for different parameter tiers (Standard, Advanced, Intelligent-Tiering)
- Tagging support

## Usage

### Basic Example

```hcl
module "ssm_parameter" {
  source = "git::https://github.com/your-org/terraform-modules.git//modules/ssm-parameter?ref=ssm-parameter/v1.0.0"

  name  = "/config/my-app/database/host"
  type  = "String"
  value = "db.example.com"
  
  tags = {
    Environment = "dev"
    Project     = "my-project"
  }
}
```

### SecureString with KMS

```hcl
module "ssm_parameter" {
  source = "git::https://github.com/your-org/terraform-modules.git//modules/ssm-parameter?ref=ssm-parameter/v1.0.0"

  name        = "/config/my-app/database/password"
  description = "Database password"
  type        = "SecureString"
  value       = "super-secret-password"
  key_id      = "arn:aws:kms:us-east-1:123456789012:key/12345678-1234-1234-1234-123456789012"
  
  tags = {
    Environment = "prod"
  }
}
```

### StringList Example

```hcl
module "ssm_parameter" {
  source = "git::https://github.com/your-org/terraform-modules.git//modules/ssm-parameter?ref=ssm-parameter/v1.0.0"

  name  = "/config/my-app/allowed-ips"
  type  = "StringList"
  value = "10.0.0.1,10.0.0.2,10.0.0.3"
  
  tags = {
    Environment = "dev"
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
| [aws_ssm_parameter.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/ssm_parameter) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_create"></a> [create](#input\_create) | Whether to create the SSM parameter | `bool` | `true` | no |
| <a name="input_name"></a> [name](#input\_name) | Name of the SSM parameter | `string` | n/a | yes |
| <a name="input_description"></a> [description](#input\_description) | Description of the SSM parameter | `string` | `null` | no |
| <a name="input_type"></a> [type](#input\_type) | Type of SSM parameter (String, StringList, SecureString) | `string` | `"String"` | no |
| <a name="input_value"></a> [value](#input\_value) | Value of the SSM parameter | `string` | n/a | yes |
| <a name="input_tier"></a> [tier](#input\_tier) | Parameter tier (Standard, Advanced, Intelligent-Tiering) | `string` | `"Standard"` | no |
| <a name="input_key_id"></a> [key_id](#input\_key_id) | KMS key ID for SecureString type. If not provided, uses default AWS managed key | `string` | `null` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | Map of tags to assign to the SSM parameter | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_parameter_id"></a> [parameter\_id](#output\_parameter\_id) | SSM parameter ID |
| <a name="output_parameter_arn"></a> [parameter\_arn](#output\_parameter\_arn) | SSM parameter ARN |
| <a name="output_parameter_name"></a> [parameter\_name](#output\_parameter\_name) | SSM parameter name |
| <a name="output_parameter_type"></a> [parameter\_type](#output\_parameter\_type) | SSM parameter type |
| <a name="output_parameter_value"></a> [parameter\_value](#output\_parameter\_value) | SSM parameter value (sensitive) |
| <a name="output_parameter_version"></a> [parameter\_version](#output\_parameter\_version) | SSM parameter version |

