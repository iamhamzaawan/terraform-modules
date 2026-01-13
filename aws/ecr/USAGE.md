# ECR Module Usage Guide

## Initial Setup

### 1. Tag the Module

After creating the module, tag it in the terraform-modules repository:

```bash
cd terraform-modules
git add modules/ecr/
git commit -m "feat(ecr): add ECR module"
git tag ecr/v1.0.0
git push origin main
git push origin ecr/v1.0.0
```

### 2. Use in Terragrunt

Reference the module in your terragrunt-infrastructure repository:

```hcl
terraform {
  source = "git::https://github.com/your-org/terraform-modules.git//modules/ecr?ref=ecr/v1.0.0"
}
```

## Creating Multiple Repositories

Since the original implementation uses `for_each` to create multiple repositories, you have a few options:

### Option 1: Individual Terragrunt Configs (Recommended)

Create a separate terragrunt.hcl for each repository:

```
terragrunt-infrastructure/
└── environments/
    └── dev/
        └── components/
            └── ecr/
                ├── core-api/
                │   └── terragrunt.hcl
                ├── mb-web/
                │   └── terragrunt.hcl
                └── trade-service/
                    └── terragrunt.hcl
```

### Option 2: Wrapper Module

Create a wrapper module in terraform-modules that uses for_each:

```hcl
# modules/ecr-repositories/main.tf
module "ecr" {
  source = "../ecr"
  
  for_each = var.repositories
  
  repository_name      = each.value.repository_name
  image_tag_mutability = each.value.image_tag_mutability
  # ... other settings
}
```

### Option 3: Use Terragrunt run-all

You can manage all repositories together:

```bash
cd terragrunt-infrastructure/environments/dev/components/ecr
terragrunt run-all plan
terragrunt run-all apply
```

## Example: Repository with Lifecycle Policy

```hcl
inputs = {
  repository_name         = "my-app"
  image_tag_mutability    = "IMMUTABLE"
  scan_on_push            = true
  create_lifecycle_policy = true
  
  lifecycle_policy = jsonencode({
    rules = [
      {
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
      },
      {
        rulePriority = 2
        description  = "Expire images older than 90 days"
        selection = {
          tagStatus   = "untagged"
          countType   = "sinceImagePushed"
          countUnit   = "days"
          countNumber = 90
        }
        action = {
          type = "expire"
        }
      }
    ]
  })
  
  tags = {
    Environment = "prod"
  }
}
```

## Example: Repository with Cross-Account Access

```hcl
inputs = {
  repository_name = "shared-library"
  
  repository_policy_statements = [
    {
      Sid    = "AllowCrossAccountPull"
      Effect = "Allow"
      Principal = {
        AWS = [
          "arn:aws:iam::123456789012:root",
          "arn:aws:iam::987654321098:root"
        ]
      }
      Action = [
        "ecr:GetDownloadUrlForLayer",
        "ecr:BatchGetImage",
        "ecr:BatchCheckLayerAvailability"
      ]
    },
    {
      Sid    = "AllowLambdaPull"
      Effect = "Allow"
      Principal = {
        Service = "lambda.amazonaws.com"
      }
      Action = [
        "ecr:GetDownloadUrlForLayer",
        "ecr:BatchGetImage"
      ]
      Condition = {
        StringLike = {
          "aws:sourceArn" = "arn:aws:lambda:${include.env.locals.config.region}:*:function:*"
        }
      }
    }
  ]
  
  tags = {
    Environment = "shared"
  }
}
```

## Migration from Existing Implementation

To migrate from the existing `for_each` approach:

1. **Identify all repositories**: List all repositories from your `local.ecrs` map
2. **Create terragrunt configs**: Create a `terragrunt.hcl` for each repository
3. **Extract configuration**: Move repository-specific config to each terragrunt.hcl
4. **Test one repository first**: Start with a single repository to verify
5. **Gradually migrate**: Move repositories one by one or in batches

## Version Updates

When you need to update the module version:

1. Make changes in terraform-modules repo
2. Tag new version: `git tag ecr/v1.1.0`
3. Update terragrunt.hcl: `ref=ecr/v1.1.0`
4. Run: `terragrunt init -upgrade && terragrunt plan`

