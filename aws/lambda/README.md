# Lambda Module

This module manages AWS Lambda functions with support for IAM roles, function URLs, VPC configuration, and triggers.

## Features

- Create Lambda functions (Zip or Image package types)
- Automatic IAM role creation (reusing iam-role module)
- CloudWatch log group management (reusing cloudwatch-log-group module)
- Function URL support
- VPC configuration
- Dead letter queue configuration
- X-Ray tracing
- Environment variables
- Lambda permissions for triggers

## Usage

### Basic Example - Zip Package

```hcl
module "lambda" {
  source = "git::https://github.com/your-org/terraform-modules.git//aws/lambda?ref=lambda/v1.0.0"

  function_name = "my-function"
  handler       = "index.handler"
  runtime       = "python3.11"
  filename      = "function.zip"

  inline_policy_statements = {
    s3_access = {
      effect    = "Allow"
      actions   = ["s3:GetObject"]
      resources = ["arn:aws:s3:::my-bucket/*"]
    }
  }

  tags = {
    Environment = "production"
  }
}
```

### Lambda with Image Package

```hcl
module "lambda" {
  source = "git::https://github.com/your-org/terraform-modules.git//aws/lambda?ref=lambda/v1.0.0"

  function_name = "my-function"
  package_type  = "Image"
  image_uri     = "${data.aws_caller_identity.current.account_id}.dkr.ecr.${var.region}.amazonaws.com/my-image:latest"

  inline_policy_statements = {
    s3_access = {
      effect    = "Allow"
      actions   = ["s3:GetObject"]
      resources = ["arn:aws:s3:::my-bucket/*"]
    }
  }

  tags = {
    Environment = "production"
  }
}
```

### Lambda with Function URL

```hcl
module "lambda" {
  source = "git::https://github.com/your-org/terraform-modules.git//aws/lambda?ref=lambda/v1.0.0"

  function_name = "my-function"
  handler       = "index.handler"
  runtime       = "nodejs20.x"
  filename      = "function.zip"

  create_function_url              = true
  function_url_authorization_type  = "AWS_IAM"

  function_url_cors = {
    allow_origins = ["https://example.com"]
    allow_methods = ["GET", "POST"]
    allow_headers = ["Content-Type"]
    max_age       = 300
  }

  tags = {
    Environment = "production"
  }
}
```

### Lambda with VPC Configuration

```hcl
module "lambda" {
  source = "git::https://github.com/your-org/terraform-modules.git//aws/lambda?ref=lambda/v1.0.0"

  function_name = "my-function"
  handler       = "index.handler"
  runtime       = "python3.11"
  filename      = "function.zip"

  vpc_config = {
    subnet_ids         = module.vpc.private_subnet_ids
    security_group_ids = [module.lambda_sg.security_group_id]
  }

  tags = {
    Environment = "production"
  }
}
```

### Lambda with Environment Variables

```hcl
module "lambda" {
  source = "git::https://github.com/your-org/terraform-modules.git//aws/lambda?ref=lambda/v1.0.0"

  function_name = "my-function"
  handler       = "index.handler"
  runtime       = "python3.11"
  filename      = "function.zip"

  environment_variables = {
    DATABASE_URL = "postgresql://..."
    API_KEY      = "secret-key"
  }

  tags = {
    Environment = "production"
  }
}
```

### Lambda with Allowed Triggers

```hcl
module "lambda" {
  source = "git::https://github.com/your-org/terraform-modules.git//aws/lambda?ref=lambda/v1.0.0"

  function_name = "my-function"
  handler       = "index.handler"
  runtime       = "python3.11"
  filename      = "function.zip"

  allowed_triggers = {
    api_gateway = {
      principal   = "apigateway.amazonaws.com"
      source_arn = "${module.api_gateway.execution_arn}/*/*"
    }
    s3 = {
      principal   = "s3.amazonaws.com"
      source_arn  = module.s3_bucket.arn
      source_account = data.aws_caller_identity.current.account_id
    }
  }

  tags = {
    Environment = "production"
  }
}
```

### Lambda with Existing IAM Role

```hcl
module "lambda" {
  source = "git::https://github.com/your-org/terraform-modules.git//aws/lambda?ref=lambda/v1.0.0"

  function_name = "my-function"
  handler       = "index.handler"
  runtime       = "python3.11"
  filename      = "function.zip"

  create_iam_role = false
  iam_role_arn    = aws_iam_role.existing.arn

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
| [aws_lambda_function.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/lambda_function) | resource |
| [aws_lambda_function_url.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/lambda_function_url) | resource |
| [aws_lambda_permission.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/lambda_permission) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_create"></a> [create](#input\_create) | Whether to create Lambda resources | `bool` | `true` | no |
| <a name="input_function_name"></a> [function_name](#input\_function_name) | Name of the Lambda function | `string` | n/a | yes |
| <a name="input_handler"></a> [handler](#input\_handler) | Function entrypoint in your code | `string` | `null` | no |
| <a name="input_runtime"></a> [runtime](#input\_runtime) | Lambda runtime | `string` | `null` | no |
| <a name="input_package_type"></a> [package_type](#input\_package_type) | Lambda deployment package type (Zip or Image) | `string` | `"Zip"` | no |
| <a name="input_image_uri"></a> [image_uri](#input\_image_uri) | ECR image URI containing the function's deployment package | `string` | `null` | no |
| <a name="input_filename"></a> [filename](#input\_filename) | Path to the function's deployment package | `string` | `null` | no |
| <a name="input_memory_size"></a> [memory_size](#input\_memory_size) | Amount of memory in MB your Lambda Function can use at runtime | `number` | `128` | no |
| <a name="input_timeout"></a> [timeout](#input\_timeout) | Amount of time your Lambda Function has to run in seconds | `number` | `3` | no |
| <a name="input_environment_variables"></a> [environment_variables](#input\_environment_variables) | Map of environment variables for the Lambda function | `map(string)` | `{}` | no |
| <a name="input_create_iam_role"></a> [create_iam_role](#input\_create_iam_role) | Whether to create an IAM role for the Lambda function | `bool` | `true` | no |
| <a name="input_create_function_url"></a> [create_function_url](#input\_create_function_url) | Whether to create a Lambda function URL | `bool` | `false` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | Map of tags to assign to resources | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_function_name"></a> [function_name](#output\_function_name) | Lambda function name |
| <a name="output_function_arn"></a> [function_arn](#output\_function_arn) | Lambda function ARN |
| <a name="output_function_invoke_arn"></a> [function_invoke_arn](#output\_function_invoke_arn) | Lambda function invoke ARN |
| <a name="output_function_url"></a> [function_url](#output\_function_url) | Lambda function URL (if created) |
| <a name="output_iam_role_arn"></a> [iam_role_arn](#output\_iam_role_arn) | IAM role ARN for the Lambda function |
