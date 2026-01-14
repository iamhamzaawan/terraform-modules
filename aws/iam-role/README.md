# IAM Role Module

This module creates an AWS IAM role with assume role policy, managed policy attachments, and inline policies.

## Features

- Create IAM roles with custom assume role policies
- Attach AWS managed policies
- Create inline policies from statements or JSON documents
- Support for conditions in policies
- Tagging support

## Usage

### Basic Example

```hcl
module "iam_role" {
  source = "git::https://github.com/your-org/terraform-modules.git//modules/iam-role?ref=iam-role/v1.0.0"

  name = "my-role"
  
  assume_role_policy_statements = [
    {
      effect  = "Allow"
      actions = ["sts:AssumeRole"]
      principals = {
        type        = "Service"
        identifiers = ["ec2.amazonaws.com"]
      }
    }
  ]
  
  tags = {
    Environment = "dev"
  }
}
```

### With Managed Policies and Inline Policies

```hcl
module "iam_role" {
  source = "git::https://github.com/your-org/terraform-modules.git//modules/iam-role?ref=iam-role/v1.0.0"

  name        = "cloudtrail-role"
  description = "Role for CloudTrail to write to CloudWatch Logs"
  
  assume_role_policy_statements = [
    {
      sid    = "AllowCloudTrailAssumeRole"
      effect = "Allow"
      actions = ["sts:AssumeRole"]
      principals = {
        type        = "Service"
        identifiers = ["cloudtrail.amazonaws.com"]
      }
      conditions = [
        {
          test     = "StringEquals"
          variable = "aws:SourceAccount"
          values   = ["123456789012"]
        }
      ]
    }
  ]
  
  managed_policy_arns = [
    "arn:aws:iam::aws:policy/service-role/AmazonRDSEnhancedMonitoringRole"
  ]
  
  policy_statements = [
    {
      sid    = "WriteCloudWatchLogs"
      effect = "Allow"
      actions = [
        "logs:CreateLogStream",
        "logs:PutLogEvents"
      ]
      resources = ["arn:aws:logs:*:*:log-group:CloudTrail/*"]
    }
  ]
  
  tags = {
    Environment = "prod"
  }
}
```

### With Custom Assume Role Policy JSON

```hcl
module "iam_role" {
  source = "git::https://github.com/your-org/terraform-modules.git//modules/iam-role?ref=iam-role/v1.0.0"

  name = "lambda-role"
  
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = "sts:AssumeRole"
        Principal = {
          Service = "lambda.amazonaws.com"
        }
      }
    ]
  })
  
  inline_policies = {
    "s3-access" = jsonencode({
      Version = "2012-10-17"
      Statement = [
        {
          Effect = "Allow"
          Action = ["s3:GetObject"]
          Resource = ["arn:aws:s3:::my-bucket/*"]
        }
      ]
    })
  }
  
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
| [aws_iam_role.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_role) | resource |
| [aws_iam_role_policy_attachment.managed](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_role_policy_attachment) | resource |
| [aws_iam_role_policy.inline](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_role_policy) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_create"></a> [create](#input\_create) | Whether to create the IAM role | `bool` | `true` | no |
| <a name="input_name"></a> [name](#input\_name) | Name of the IAM role | `string` | n/a | yes |
| <a name="input_name_prefix"></a> [name\_prefix](#input\_name\_prefix) | Prefix for the IAM role name (alternative to name) | `string` | `null` | no |
| <a name="input_description"></a> [description](#input\_description) | Description of the IAM role | `string` | `null` | no |
| <a name="input_assume_role_policy"></a> [assume\_role\_policy](#input\_assume\_role\_policy) | Assume role policy document (JSON string). If not provided, will use assume\_role\_policy\_statements | `string` | `null` | no |
| <a name="input_assume_role_policy_statements"></a> [assume\_role\_policy\_statements](#input\_assume\_role\_policy\_statements) | List of assume role policy statements. Will be combined into a policy document | `list(object)` | `[]` | no |
| <a name="input_managed_policy_arns"></a> [managed\_policy\_arns](#input\_managed\_policy\_arns) | List of AWS managed policy ARNs to attach | `list(string)` | `[]` | no |
| <a name="input_inline_policies"></a> [inline\_policies](#input\_inline\_policies) | Map of inline policy names to policy documents (JSON strings) | `map(string)` | `{}` | no |
| <a name="input_policy_statements"></a> [policy\_statements](#input\_policy\_statements) | List of policy statements to create as inline policies. Will be combined into a single policy named 'inline-policy' | `list(object)` | `[]` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | Map of tags to assign to the IAM role | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_role_id"></a> [role\_id](#output\_role\_id) | IAM role ID |
| <a name="output_role_arn"></a> [role\_arn](#output\_role\_arn) | IAM role ARN |
| <a name="output_role_name"></a> [role\_name](#output\_role\_name) | IAM role name |
| <a name="output_role_unique_id"></a> [role\_unique\_id](#output\_role\_unique\_id) | IAM role unique ID |

