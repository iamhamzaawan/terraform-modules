# ECR Module

This module creates an AWS ECR (Elastic Container Registry) repository with configurable settings for image scanning, encryption, lifecycle policies, and repository policies.

## Features

- Create ECR repositories with configurable settings
- Image tag mutability (MUTABLE or IMMUTABLE)
- Image scanning on push
- Encryption (AES256 or KMS)
- Lifecycle policies
- Repository policies with IAM statements
- Tagging support

## Usage

### Basic Example

```hcl
module "ecr" {
  source = "git::https://github.com/your-org/terraform-modules.git//modules/ecr?ref=ecr/v1.0.0"

  repository_name      = "my-app"
  image_tag_mutability = "IMMUTABLE"
  scan_on_push         = true

  tags = {
    Environment = "dev"
    Project     = "my-project"
  }
}
```

### With Lifecycle Policy

```hcl
module "ecr" {
  source = "git::https://github.com/your-org/terraform-modules.git//modules/ecr?ref=ecr/v1.0.0"

  repository_name         = "my-app"
  create_lifecycle_policy = true
  lifecycle_policy = jsonencode({
    rules = [{
      rulePriority = 1
      description  = "Keep last 10 images"
      selection = {
        tagStatus     = "any"
        countType     = "imageCountMoreThan"
        countNumber   = 10
      }
      action = {
        type = "expire"
      }
    }]
  })

  tags = {
    Environment = "prod"
  }
}
```

### With Repository Policy

```hcl
module "ecr" {
  source = "git::https://github.com/your-org/terraform-modules.git//modules/ecr?ref=ecr/v1.0.0"

  repository_name = "my-app"
  
  repository_policy_statements = [
    {
      Sid    = "AllowPull"
      Effect = "Allow"
      Principal = {
        AWS = "arn:aws:iam::123456789012:root"
      }
      Action = [
        "ecr:GetDownloadUrlForLayer",
        "ecr:BatchGetImage",
        "ecr:BatchCheckLayerAvailability"
      ]
    }
  ]
}
```

### With Convenience Access Variables

```hcl
module "ecr" {
  source = "git::https://github.com/your-org/terraform-modules.git//modules/ecr?ref=ecr/v1.0.0"

  repository_name = "my-app"
  
  # Grant read access to other accounts
  repository_read_access_arns = [
    "arn:aws:iam::123456789012:root",
    "arn:aws:iam::987654321098:root"
  ]
  
  # Grant read/write access to current account
  repository_read_write_access_arns = [
    "arn:aws:iam::111111111111:root"
  ]
  
  # Grant Lambda functions read access
  repository_lambda_read_access_arns = [
    "arn:aws:lambda:us-east-1:111111111111:function:my-function"
  ]
}
```

### With Combined Policy Statements

```hcl
module "ecr" {
  source = "git::https://github.com/your-org/terraform-modules.git//modules/ecr?ref=ecr/v1.0.0"

  repository_name = "my-app"
  
  # Use convenience variables
  repository_read_access_arns = [
    "arn:aws:iam::123456789012:root"
  ]
  
  # Add custom policy statements
  repository_policy_statements = [
    {
      Sid    = "CustomPolicy"
      Effect = "Allow"
      Principal = {
        Service = "ecs-tasks.amazonaws.com"
      }
      Action = [
        "ecr:BatchGetImage",
        "ecr:GetDownloadUrlForLayer"
      ]
    }
  ]
}
```

### With KMS Encryption

```hcl
module "ecr" {
  source = "git::https://github.com/your-org/terraform-modules.git//modules/ecr?ref=ecr/v1.0.0"

  repository_name  = "my-app"
  encryption_type  = "KMS"
  kms_key          = "arn:aws:kms:us-east-1:123456789012:key/12345678-1234-1234-1234-123456789012"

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
| [aws_ecr_repository.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/ecr_repository) | resource |
| [aws_ecr_lifecycle_policy.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/ecr_lifecycle_policy) | resource |
| [aws_ecr_repository_policy.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/ecr_repository_policy) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_create"></a> [create](#input\_create) | Whether to create the ECR repository | `bool` | `true` | no |
| <a name="input_repository_name"></a> [repository\_name](#input\_repository\_name) | Name of the ECR repository | `string` | n/a | yes |
| <a name="input_image_tag_mutability"></a> [image\_tag\_mutability](#input\_image\_tag\_mutability) | The tag mutability setting for the repository. Must be one of: MUTABLE or IMMUTABLE | `string` | `"IMMUTABLE"` | no |
| <a name="input_scan_on_push"></a> [scan\_on\_push](#input\_scan\_on\_push) | Indicates whether images are scanned after being pushed to the repository | `bool` | `true` | no |
| <a name="input_encryption_type"></a> [encryption\_type](#input\_encryption\_type) | The encryption type to use for the repository. Valid values are AES256 or KMS | `string` | `"AES256"` | no |
| <a name="input_kms_key"></a> [kms\_key](#input\_kms\_key) | The KMS key to use when encryption\_type is KMS | `string` | `null` | no |
| <a name="input_create_lifecycle_policy"></a> [create\_lifecycle\_policy](#input\_create\_lifecycle\_policy) | Whether to create a lifecycle policy for the repository | `bool` | `false` | no |
| <a name="input_lifecycle_policy"></a> [lifecycle\_policy](#input\_lifecycle\_policy) | The policy document for the lifecycle policy. This is a JSON document | `string` | `null` | no |
| <a name="input_repository_policy_statements"></a> [repository\_policy\_statements](#input\_repository\_policy\_statements) | Map or list of IAM policy statements for the repository policy. Supports both formats for compatibility. | `any` | `{}` | no |
| <a name="input_repository_read_access_arns"></a> [repository\_read\_access\_arns](#input\_repository\_read\_access\_arns) | List of ARNs that should have read access to the repository. Automatically creates policy statements. | `list(string)` | `[]` | no |
| <a name="input_repository_read_write_access_arns"></a> [repository\_read\_write\_access\_arns](#input\_repository\_read\_write\_access\_arns) | List of ARNs that should have read/write access to the repository. Automatically creates policy statements. | `list(string)` | `[]` | no |
| <a name="input_repository_lambda_read_access_arns"></a> [repository\_lambda\_read\_access\_arns](#input\_repository\_lambda\_read\_access\_arns) | List of Lambda function ARNs that should have read access to the repository. Automatically creates policy statements with appropriate conditions. | `list(string)` | `[]` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | Map of tags to assign to the repository | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_repository_arn"></a> [repository\_arn](#output\_repository\_arn) | Full ARN of the repository |
| <a name="output_repository_name"></a> [repository\_name](#output\_repository\_name) | Name of the repository |
| <a name="output_repository_url"></a> [repository\_url](#output\_repository\_url) | The URL of the repository |
| <a name="output_registry_id"></a> [registry\_id](#output\_registry\_id) | The registry ID where the repository was created |
| <a name="output_repository_uri"></a> [repository\_uri](#output\_repository\_uri) | The URI of the repository |

## Examples

See the `examples/` directory for more usage examples.

