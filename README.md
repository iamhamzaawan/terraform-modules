# Terraform Modules

This repository contains reusable Terraform modules for infrastructure provisioning.

## Structure

```
terraform-modules/
├── aws-ecr/      # AWS ECR Repository module
└── ...
```

## Module Versioning

Each module is versioned using Git tags in the format: `module-name/vX.Y.Z`

Example:
- `aws-ecr/v1.0.0`

## Using Modules

Modules are referenced from the `terragrunt-infrastructure` repository:

```hcl
terraform {
  source = "git::https://github.com/your-org/terraform-modules.git//aws-ecr?ref=aws-ecr/v1.0.0"
}
```

## Contributing

1. Create a feature branch
2. Make your changes
3. Test the module
4. Create a PR
5. After merge, tag the new version:
   ```bash
   git tag aws-ecr/v1.1.0
   git push origin aws-ecr/v1.1.0
   ```

## Available Modules

### AWS ECR
Creates AWS ECR (Elastic Container Registry) repositories with configurable settings for image scanning, encryption, lifecycle policies, and repository policies.

See [aws-ecr/README.md](aws-ecr/README.md) for details.
