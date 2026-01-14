# MSK Connector Module

This module manages AWS MSK Connect connectors with support for IAM roles, CloudWatch logging, and custom plugins.

## Features

- Create MSK Connect connectors
- Automatic IAM role creation (reusing iam-role module)
- CloudWatch log group management (reusing cloudwatch-log-group module)
- Custom plugin support
- Worker configuration management
- Automatic versioning of worker configurations

## Usage

### Basic Example

```hcl
module "msk_connector" {
  source = "git::https://github.com/your-org/terraform-modules.git//aws/msk-connector?ref=msk-connector/v1.0.0"

  name                = "my-connector"
  kafka_cluster_name  = "my-kafka-cluster"
  
  connector_configuration = {
    "connector.class" = "io.confluent.connect.s3.S3SinkConnector"
    "s3.region"      = "us-east-1"
    "s3.bucket.name" = "my-bucket"
  }

  properties_file_content = <<-EOF
    key.converter=org.apache.kafka.connect.storage.StringConverter
    value.converter=org.apache.kafka.connect.storage.StringConverter
  EOF

  connector_plugin_bucket_arn = "arn:aws:s3:::my-plugin-bucket"
  connector_plugin_key        = "plugins/my-connector-plugin.zip"

  subnets          = ["subnet-12345678", "subnet-87654321"]
  security_group_id = "sg-12345678"

  kafka_topics = ["topic1", "topic2"]
  kafka_groups = ["group1"]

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
| <a name="requirement_random"></a> [random](#requirement\_random) | >= 3.0.0 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_aws"></a> [aws](#provider\_aws) | >= 4.0.0 |
| <a name="provider_random"></a> [random](#provider\_random) | >= 3.0.0 |

## Resources

| Name | Type |
|------|------|
| [aws_mskconnect_connector.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/mskconnect_connector) | resource |
| [aws_mskconnect_custom_plugin.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/mskconnect_custom_plugin) | resource |
| [aws_mskconnect_worker_configuration.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/mskconnect_worker_configuration) | resource |
| [random_id.worker_config](https://registry.terraform.io/providers/hashicorp/random/latest/docs/resources/id) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_name"></a> [name](#input\_name) | Connector name | `string` | n/a | yes |
| <a name="input_kafka_cluster_name"></a> [kafka_cluster_name](#input\_kafka_cluster_name) | Kafka cluster name | `string` | n/a | yes |
| <a name="input_connector_configuration"></a> [connector_configuration](#input\_connector_configuration) | Connector configuration map | `map(string)` | n/a | yes |
| <a name="input_properties_file_content"></a> [properties_file_content](#input\_properties_file_content) | Worker configuration properties file content | `string` | n/a | yes |
| <a name="input_connector_plugin_bucket_arn"></a> [connector_plugin_bucket_arn](#input\_connector_plugin_bucket_arn) | S3 bucket ARN for connector plugin | `string` | n/a | yes |
| <a name="input_connector_plugin_key"></a> [connector_plugin_key](#input\_connector_plugin_key) | S3 bucket key (path) for connector plugin | `string` | n/a | yes |
| <a name="input_subnets"></a> [subnets](#input\_subnets) | List of subnets where connector should be deployed | `list(string)` | n/a | yes |
| <a name="input_security_group_id"></a> [security_group_id](#input\_security_group_id) | Security group ID for connector | `string` | n/a | yes |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_connector_id"></a> [connector_id](#output\_connector_id) | MSK connector ID |
| <a name="output_connector_arn"></a> [connector_arn](#output\_connector_arn) | MSK connector ARN |
| <a name="output_iam_role_arn"></a> [iam_role_arn](#output\_iam_role_arn) | IAM role ARN for the connector |
