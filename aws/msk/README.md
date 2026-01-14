# MSK Module

This module manages AWS MSK (Managed Streaming for Apache Kafka) clusters.

## Features

- Create MSK clusters
- Support for SASL/IAM and SASL/SCRAM authentication
- TLS encryption
- Enhanced monitoring
- CloudWatch, Firehose, and S3 logging
- Open monitoring (Prometheus)
- Configuration management

## Usage

### Basic Example

```hcl
module "msk" {
  source = "git::https://github.com/your-org/terraform-modules.git//aws/msk?ref=msk/v1.0.0"

  cluster_name           = "my-kafka-cluster"
  kafka_version          = "3.5.1"
  number_of_broker_nodes = 3

  broker_node_group_info = {
    instance_type   = "kafka.m5.large"
    ebs_volume_size = 1000
    client_subnets  = module.vpc.private_subnet_ids
    security_groups  = [module.kafka_sg.security_group_id]
  }

  encryption_info = {
    encryption_in_transit = {
      client_broker = "TLS"
      in_cluster    = true
    }
  }

  tags = {
    Environment = "production"
  }
}
```

### MSK with SASL/SCRAM Authentication

```hcl
module "msk" {
  source = "git::https://github.com/your-org/terraform-modules.git//aws/msk?ref=msk/v1.0.0"

  cluster_name           = "my-kafka-cluster"
  kafka_version          = "3.5.1"
  number_of_broker_nodes = 3

  broker_node_group_info = {
    instance_type   = "kafka.m5.large"
    ebs_volume_size = 1000
    client_subnets  = module.vpc.private_subnet_ids
    security_groups  = [module.kafka_sg.security_group_id]
  }

  client_authentication = {
    sasl = {
      scram = {
        enabled = true
      }
    }
  }

  encryption_info = {
    encryption_in_transit = {
      client_broker = "TLS"
      in_cluster    = true
    }
  }

  tags = {
    Environment = "production"
  }
}
```

### MSK with Enhanced Monitoring and Logging

```hcl
module "msk" {
  source = "git::https://github.com/your-org/terraform-modules.git//aws/msk?ref=msk/v1.0.0"

  cluster_name           = "my-kafka-cluster"
  kafka_version          = "3.5.1"
  number_of_broker_nodes = 3
  enhanced_monitoring    = "PER_TOPIC_PER_PARTITION"

  broker_node_group_info = {
    instance_type   = "kafka.m5.large"
    ebs_volume_size = 1000
    client_subnets  = module.vpc.private_subnet_ids
    security_groups  = [module.kafka_sg.security_group_id]
  }

  logging_info = {
    broker_logs = {
      cloudwatch_logs = {
        enabled   = true
        log_group = module.cloudwatch_log_group.log_group_name
      }
    }
  }

  open_monitoring = {
    prometheus = {
      jmx_exporter = {
        enabled_in_broker = true
      }
      node_exporter = {
        enabled_in_broker = true
      }
    }
  }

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
| [aws_msk_cluster.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/msk_cluster) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_create"></a> [create](#input\_create) | Whether to create MSK cluster | `bool` | `true` | no |
| <a name="input_cluster_name"></a> [cluster_name](#input\_cluster_name) | Name of the MSK cluster | `string` | n/a | yes |
| <a name="input_kafka_version"></a> [kafka_version](#input\_kafka_version) | Kafka version | `string` | n/a | yes |
| <a name="input_number_of_broker_nodes"></a> [number_of_broker_nodes](#input\_number_of_broker_nodes) | Number of broker nodes | `number` | n/a | yes |
| <a name="input_broker_node_group_info"></a> [broker_node_group_info](#input\_broker_node_group_info) | Broker node group information | `object` | n/a | yes |
| <a name="input_encryption_info"></a> [encryption_info](#input\_encryption_info) | Encryption information | `object` | `{}` | no |
| <a name="input_client_authentication"></a> [client_authentication](#input\_client_authentication) | Client authentication configuration | `object` | `{}` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | Map of tags to assign to resources | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_cluster_arn"></a> [cluster_arn](#output\_cluster_arn) | MSK cluster ARN |
| <a name="output_bootstrap_brokers_tls"></a> [bootstrap_brokers_tls](#output\_bootstrap_brokers_tls) | TLS connection host:port pairs |
| <a name="output_bootstrap_brokers_sasl_scram"></a> [bootstrap_brokers_sasl_scram](#output\_bootstrap_brokers_sasl_scram) | SASL SCRAM connection host:port pairs |
