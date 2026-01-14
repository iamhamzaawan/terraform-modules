# SQS Module

This module manages AWS SQS queues with support for FIFO queues, dead letter queues, encryption, and queue policies.

## Features

- Create standard or FIFO queues
- Dead letter queue support
- Queue policies
- KMS encryption
- Content-based deduplication (FIFO)
- Message retention and visibility timeout configuration

## Usage

### Basic Example

```hcl
module "sqs_queue" {
  source = "git::https://github.com/your-org/terraform-modules.git//aws/sqs?ref=sqs/v1.0.0"

  name = "my-queue"

  tags = {
    Environment = "production"
  }
}
```

### Queue with Dead Letter Queue

```hcl
module "sqs_queue" {
  source = "git::https://github.com/your-org/terraform-modules.git//aws/sqs?ref=sqs/v1.0.0"

  name         = "my-queue"
  create_dlq   = true
  max_receive_count = 5

  tags = {
    Environment = "production"
  }
}
```

### FIFO Queue

```hcl
module "sqs_queue" {
  source = "git::https://github.com/your-org/terraform-modules.git//aws/sqs?ref=sqs/v1.0.0"

  name      = "my-queue"
  fifo_queue = true
  content_based_deduplication = true

  tags = {
    Environment = "production"
  }
}
```

### Queue with Policy

```hcl
module "sqs_queue" {
  source = "git::https://github.com/your-org/terraform-modules.git//aws/sqs?ref=sqs/v1.0.0"

  name                = "my-queue"
  create_queue_policy = true

  queue_policy_statements = {
    allow_lambda = {
      effect  = "Allow"
      actions = ["sqs:SendMessage"]
      principals = [
        {
          type        = "AWS"
          identifiers = [aws_lambda_function.this.arn]
        }
      ]
    }
  }

  tags = {
    Environment = "production"
  }
}
```

### Queue with KMS Encryption

```hcl
module "sqs_queue" {
  source = "git::https://github.com/your-org/terraform-modules.git//aws/sqs?ref=sqs/v1.0.0"

  name                        = "my-queue"
  enable_server_side_encryption = true
  kms_master_key_id           = module.kms_key.key_arn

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
| [aws_sqs_queue.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/sqs_queue) | resource |
| [aws_sqs_queue.dlq](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/sqs_queue) | resource |
| [aws_sqs_queue_policy.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/sqs_queue_policy) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_create"></a> [create](#input\_create) | Whether to create SQS resources | `bool` | `true` | no |
| <a name="input_name"></a> [name](#input\_name) | Name of the SQS queue | `string` | n/a | yes |
| <a name="input_fifo_queue"></a> [fifo_queue](#input\_fifo_queue) | Whether to create a FIFO queue | `bool` | `false` | no |
| <a name="input_create_dlq"></a> [create_dlq](#input\_create_dlq) | Whether to create a dead letter queue | `bool` | `false` | no |
| <a name="input_visibility_timeout_seconds"></a> [visibility_timeout_seconds](#input\_visibility_timeout_seconds) | Visibility timeout for the queue | `number` | `30` | no |
| <a name="input_message_retention_seconds"></a> [message_retention_seconds](#input\_message_retention_seconds) | Number of seconds to retain messages | `number` | `345600` | no |
| <a name="input_max_receive_count"></a> [max_receive_count](#input\_max_receive_count) | Maximum number of receives before moving to DLQ | `number` | `3` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | Map of tags to assign to resources | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_queue_id"></a> [queue_id](#output\_queue_id) | SQS queue ID |
| <a name="output_queue_arn"></a> [queue_arn](#output\_queue_arn) | SQS queue ARN |
| <a name="output_queue_url"></a> [queue_url](#output\_queue_url) | SQS queue URL |
| <a name="output_dlq_arn"></a> [dlq_arn](#output\_dlq_arn) | Dead letter queue ARN (if created) |
