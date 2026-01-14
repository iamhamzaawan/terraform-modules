# Secrets Manager Module

This module manages AWS Secrets Manager secrets and their versions.

## Features

- Create secrets with optional descriptions
- Support for string and binary secrets
- KMS encryption support
- Secret rotation configuration
- Recovery window configuration
- Resource policies

## Usage

### Basic Example

```hcl
module "secrets" {
  source = "git::https://github.com/your-org/terraform-modules.git//aws/secrets-manager?ref=secrets-manager/v1.0.0"

  secrets = {
    api_key = {
      name        = "/config/myapp/api-key"
      description = "API key for my application"
      value       = "my-secret-value"
    }
    database_password = {
      name        = "/config/myapp/db-password"
      description = "Database password"
      value       = random_password.db_password.result
    }
  }

  tags = {
    Environment = "production"
  }
}
```

### Secrets with KMS Encryption

```hcl
module "secrets" {
  source = "git::https://github.com/your-org/terraform-modules.git//aws/secrets-manager?ref=secrets-manager/v1.0.0"

  secrets = {
    api_key = {
      name        = "/config/myapp/api-key"
      description = "API key for my application"
      kms_key_id  = module.kms_key.key_arn
      value       = "my-secret-value"
    }
  }

  tags = {
    Environment = "production"
  }
}
```

### Secrets with Rotation

```hcl
module "secrets" {
  source = "git::https://github.com/your-org/terraform-modules.git//aws/secrets-manager?ref=secrets-manager/v1.0.0"

  secrets = {
    database_password = {
      name                = "/config/myapp/db-password"
      description         = "Database password"
      rotation_enabled    = true
      rotation_lambda_arn = aws_lambda_function.rotation.arn
      rotation_rules = {
        automatically_after_days = 30
      }
      value = random_password.db_password.result
    }
  }

  tags = {
    Environment = "production"
  }
}
```

### Binary Secrets

```hcl
module "secrets" {
  source = "git::https://github.com/your-org/terraform-modules.git//aws/secrets-manager?ref=secrets-manager/v1.0.0"

  secrets = {
    certificate = {
      name         = "/config/myapp/certificate"
      description  = "SSL certificate"
      secret_binary = filebase64("certificate.pem")
    }
  }

  tags = {
    Environment = "production"
  }
}
```

### Secrets with Resource Policy

```hcl
module "secrets" {
  source = "git::https://github.com/your-org/terraform-modules.git//aws/secrets-manager?ref=secrets-manager/v1.0.0"

  secrets = {
    api_key = {
      name        = "/config/myapp/api-key"
      description = "API key for my application"
      policy      = data.aws_iam_policy_document.secret_policy.json
      value       = "my-secret-value"
    }
  }

  tags = {
    Environment = "production"
  }
}

data "aws_iam_policy_document" "secret_policy" {
  statement {
    effect = "Allow"
    principals {
      type        = "AWS"
      identifiers = [aws_iam_role.app.arn]
    }
    actions = [
      "secretsmanager:GetSecretValue",
      "secretsmanager:DescribeSecret"
    ]
    resources = ["*"]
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
| [aws_secretsmanager_secret.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/secretsmanager_secret) | resource |
| [aws_secretsmanager_secret_version.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/secretsmanager_secret_version) | resource |
| [aws_secretsmanager_secret_rotation.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/secretsmanager_secret_rotation) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_create"></a> [create](#input\_create) | Whether to create Secrets Manager resources | `bool` | `true` | no |
| <a name="input_secrets"></a> [secrets](#input\_secrets) | Map of secrets to create | `map(object)` | `{}` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | Map of tags to assign to all secrets | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_secret_ids"></a> [secret_ids](#output\_secret_ids) | Map of Secrets Manager secret IDs |
| <a name="output_secret_arns"></a> [secret_arns](#output\_secret_arns) | Map of Secrets Manager secret ARNs |
| <a name="output_secret_names"></a> [secret_names](#output\_secret_names) | Map of Secrets Manager secret names |
| <a name="output_secret_versions"></a> [secret_versions](#output\_secret_versions) | Map of Secrets Manager secret version IDs |
