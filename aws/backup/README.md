# AWS Backup Module

This module manages AWS Backup vaults, plans, and selections with IAM role creation.

## Features

- Create backup vaults with KMS encryption
- Create backup plans with multiple rules
- Create backup selections with tag-based or resource-based selection
- Automatic IAM role creation (reusing iam-role module)
- Support for lifecycle policies
- Support for cross-region copy actions

## Usage

### Basic Example

```hcl
module "backup" {
  source = "git::https://github.com/your-org/terraform-modules.git//aws/backup?ref=backup/v1.0.0"

  vault_name = "my-backup-vault"
  plan_name  = "daily-backup"

  rules = [
    {
      name     = "daily"
      schedule = "cron(0 1 * * ? *)"
      lifecycle = {
        delete_after = 30
      }
    }
  ]

  selections = [
    {
      name = "by-tag"
      selection_tags = [
        {
          type  = "STRINGEQUALS"
          key   = "Backup"
          value = "true"
        }
      ]
    }
  ]

  tags = {
    Environment = "production"
  }
}
```

### Backup with Lifecycle Policies

```hcl
module "backup" {
  source = "git::https://github.com/your-org/terraform-modules.git//aws/backup?ref=backup/v1.0.0"

  vault_name = "my-backup-vault"
  plan_name  = "daily-backup"

  rules = [
    {
      name     = "daily"
      schedule = "cron(0 1 * * ? *)"
      lifecycle = {
        cold_storage_after = 30
        delete_after       = 90
      }
    }
  ]

  selections = [
    {
      name = "by-tag"
      selection_tags = [
        {
          type  = "STRINGEQUALS"
          key   = "Backup"
          value = "true"
        }
      ]
    }
  ]

  tags = {
    Environment = "production"
  }
}
```

### Backup with Resource Selection

```hcl
module "backup" {
  source = "git::https://github.com/your-org/terraform-modules.git//aws/backup?ref=backup/v1.0.0"

  vault_name = "my-backup-vault"
  plan_name  = "daily-backup"

  rules = [
    {
      name     = "daily"
      schedule = "cron(0 1 * * ? *)"
    }
  ]

  selections = [
    {
      name = "rds-instances"
      resources = [
        module.rds.db_instance_arn
      ]
    }
  ]

  tags = {
    Environment = "production"
  }
}
```

### Backup with Cross-Region Copy

```hcl
module "backup" {
  source = "git::https://github.com/your-org/terraform-modules.git//aws/backup?ref=backup/v1.0.0"

  vault_name = "my-backup-vault"
  plan_name  = "daily-backup"

  rules = [
    {
      name     = "daily"
      schedule = "cron(0 1 * * ? *)"
      copy_actions = [
        {
          destination_vault_arn = "arn:aws:backup:us-east-1:123456789012:backup-vault:backup-vault"
          lifecycle = {
            delete_after = 365
          }
        }
      ]
    }
  ]

  selections = [
    {
      name = "by-tag"
      selection_tags = [
        {
          type  = "STRINGEQUALS"
          key   = "Backup"
          value = "true"
        }
      ]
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
| [aws_backup_vault.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/backup_vault) | resource |
| [aws_backup_plan.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/backup_plan) | resource |
| [aws_backup_selection.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/backup_selection) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_create"></a> [create](#input\_create) | Whether to create AWS Backup resources | `bool` | `true` | no |
| <a name="input_vault_name"></a> [vault_name](#input\_vault_name) | Name of the backup vault | `string` | n/a | yes |
| <a name="input_plan_name"></a> [plan_name](#input\_plan_name) | Name of the backup plan | `string` | n/a | yes |
| <a name="input_rules"></a> [rules](#input\_rules) | List of backup rules | `list(object)` | `[]` | no |
| <a name="input_selections"></a> [selections](#input\_selections) | List of backup selections | `list(object)` | `[]` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | Map of tags to assign to resources | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_vault_id"></a> [vault_id](#output\_vault_id) | Backup vault ID |
| <a name="output_vault_arn"></a> [vault_arn](#output\_vault_arn) | Backup vault ARN |
| <a name="output_plan_id"></a> [plan_id](#output\_plan_id) | Backup plan ID |
| <a name="output_backup_role_arn"></a> [backup_role_arn](#output\_backup_role_arn) | IAM role ARN for backup |
