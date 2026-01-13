# KMS Module

This module creates an AWS KMS (Key Management Service) key with configurable settings for key rotation, usage, and access policies.

## Features

- Create KMS keys with configurable settings
- Key rotation support
- Key usage configuration (ENCRYPT_DECRYPT, SIGN_VERIFY, GENERATE_VERIFY_MAC)
- Customer master key spec (symmetric or asymmetric)
- Key owners, administrators, and users management
- Key aliases
- Tagging support

## Usage

### Basic Example

```hcl
module "kms_key" {
  source = "git::https://github.com/your-org/terraform-modules.git//modules/kms?ref=kms/v1.0.0"

  description = "KMS key for encrypting/decrypting data"
  aliases     = ["my-key"]

  tags = {
    Environment = "dev"
    Project     = "my-project"
  }
}
```

### With Key Access Control

```hcl
module "kms_key" {
  source = "git::https://github.com/your-org/terraform-modules.git//modules/kms?ref=kms/v1.0.0"

  description = "KMS key for application encryption"

  key_owners = [
    "arn:aws:iam::123456789012:root"
  ]

  key_administrators = [
    "arn:aws:iam::123456789012:role/admin-role"
  ]

  key_users = [
    "arn:aws:iam::123456789012:role/app-role"
  ]

  aliases = ["app-encryption-key"]

  tags = {
    Environment = "prod"
  }
}
```

### With Key Rotation

```hcl
module "kms_key" {
  source = "git::https://github.com/your-org/terraform-modules.git//modules/kms?ref=kms/v1.0.0"

  description         = "KMS key with automatic rotation"
  enable_key_rotation = true
  aliases             = ["rotating-key"]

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
| [aws_kms_key.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/kms_key) | resource |
| [aws_kms_alias.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/kms_alias) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_create"></a> [create](#input\_create) | Whether to create the KMS key | `bool` | `true` | no |
| <a name="input_description"></a> [description](#input\_description) | Description of the KMS key | `string` | `"KMS key"` | no |
| <a name="input_deletion_window_in_days"></a> [deletion\_window\_in\_days](#input\_deletion\_window\_in\_days) | Duration in days after which the key is deleted after destruction of the resource | `number` | `30` | no |
| <a name="input_enable_key_rotation"></a> [enable\_key\_rotation](#input\_enable\_key\_rotation) | Specifies whether key rotation is enabled | `bool` | `false` | no |
| <a name="input_key_usage"></a> [key\_usage](#input\_key\_usage) | Specifies the intended use of the key. Valid values: ENCRYPT_DECRYPT, SIGN_VERIFY, or GENERATE_VERIFY_MAC | `string` | `"ENCRYPT_DECRYPT"` | no |
| <a name="input_customer_master_key_spec"></a> [customer\_master\_key\_spec](#input\_customer\_master\_key\_spec) | Specifies whether the key contains a symmetric key or an asymmetric key pair | `string` | `"SYMMETRIC_DEFAULT"` | no |
| <a name="input_key_owners"></a> [key\_owners](#input\_key\_owners) | List of ARNs that should have full access to the key (key owners) | `list(string)` | `[]` | no |
| <a name="input_key_administrators"></a> [key\_administrators](#input\_key\_administrators) | List of ARNs that should have administrative access to the key | `list(string)` | `[]` | no |
| <a name="input_key_users"></a> [key\_users](#input\_key\_users) | List of ARNs that should have usage access to the key | `list(string)` | `[]` | no |
| <a name="input_aliases"></a> [aliases](#input\_aliases) | List of aliases to create for the KMS key | `list(string)` | `[]` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | Map of tags to assign to the KMS key | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_key_id"></a> [key\_id](#output\_key\_id) | The globally unique identifier for the key |
| <a name="output_key_arn"></a> [key\_arn](#output\_key\_arn) | The Amazon Resource Name (ARN) of the key |
| <a name="output_alias_arns"></a> [alias\_arns](#output\_alias\_arns) | Map of alias names to their ARNs |
| <a name="output_alias_names"></a> [alias\_names](#output\_alias\_names) | Map of alias names to their full names |

## Examples

See the `examples/` directory for more usage examples.

