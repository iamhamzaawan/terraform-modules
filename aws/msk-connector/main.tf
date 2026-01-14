# Data Sources
data "aws_region" "current" {}
data "aws_caller_identity" "current" {}

data "aws_msk_cluster" "cluster" {
  cluster_name = var.kafka_cluster_name
}

# CloudWatch Log Group
module "cloudwatch_log_group" {
  source = "../cloudwatch-log-group"
  count  = local.create_cloudwatch_log_group ? 1 : 0

  name              = local.cloudwatch_log_group_name
  retention_in_days = var.cloudwatch_log_retention_in_days

  tags = var.tags
}

# IAM Role for MSK Connector
module "connector_role" {
  source = "../iam-role"
  count  = local.create_count

  name = "${var.name}-connector-role"

  assume_role_policy_statements = [
    {
      effect  = "Allow"
      actions = ["sts:AssumeRole"]
      principals = {
        type        = "Service"
        identifiers = ["kafkaconnect.amazonaws.com"]
      }
    }
  ]

  inline_policy_statements = {
    KafkaAccess = {
      effect  = "Allow"
      actions = [
        "kafka-cluster:Connect",
        "kafka-cluster:DescribeCluster",
        "kafka-cluster:ReadData",
        "kafka-cluster:DescribeTopic",
        "kafka-cluster:CreateTopic",
        "kafka-cluster:WriteData",
        "kafka-cluster:DescribeTopicDynamicConfiguration",
        "kafka-cluster:AlterGroup",
        "kafka-cluster:DescribeGroup"
      ]
      resources = concat(
        [data.aws_msk_cluster.cluster.arn],
        [for topic in var.kafka_topics : "${local.kafka_topic_arn_prefix}/${topic}"],
        ["${local.kafka_topic_arn_prefix}/__amazon_msk_connect_*"],
        [for group in var.kafka_groups : "${local.kafka_group_arn_prefix}/${group}"],
        ["${local.kafka_group_arn_prefix}/__amazon_msk_connect_*", "${local.kafka_group_arn_prefix}/connect-*"]
      )
    }
    EC2NetworkInterface = {
      effect  = "Allow"
      actions = [
        "ec2:CreateNetworkInterface",
        "ec2:CreateNetworkInterfacePermission",
        "ec2:DescribeNetworkInterfaces",
        "ec2:AttachNetworkInterface",
        "ec2:DetachNetworkInterface",
        "ec2:DeleteNetworkInterface",
        "ec2:CreateTags"
      ]
      resources = ["*"]
    }
  }

  tags = var.tags
}

# MSK Connect Custom Plugin
resource "aws_mskconnect_custom_plugin" "this" {
  count = local.create_count

  name         = "${var.name}-plugin"
  content_type = "ZIP"
  location {
    s3 {
      bucket_arn = var.connector_plugin_bucket_arn
      file_key   = var.connector_plugin_key
    }
  }

  tags = var.tags
}

# Random ID for worker configuration versioning
resource "random_id" "worker_config" {
  count = local.create_count

  keepers = {
    checksum = sha256(var.properties_file_content)
  }

  byte_length = 10
}

# MSK Connect Worker Configuration
resource "aws_mskconnect_worker_configuration" "this" {
  count = local.create_count

  name                    = "${var.name}-${random_id.worker_config[0].hex}"
  properties_file_content = var.properties_file_content

  tags = var.tags
}

# MSK Connect Connector
resource "aws_mskconnect_connector" "this" {
  count = local.create_count

  name = var.name

  kafkaconnect_version = var.kafkaconnect_version

  capacity {
    provisioned_capacity {
      mcu_count    = var.capacity.mcu_count
      worker_count = var.capacity.worker_count
    }
  }

  connector_configuration = var.connector_configuration

  kafka_cluster {
    apache_kafka_cluster {
      bootstrap_servers = data.aws_msk_cluster.cluster.bootstrap_brokers_sasl_iam

      vpc {
        security_groups = [var.security_group_id]
        subnets         = var.subnets
      }
    }
  }

  kafka_cluster_client_authentication {
    authentication_type = "IAM"
  }

  kafka_cluster_encryption_in_transit {
    encryption_type = "TLS"
  }

  plugin {
    custom_plugin {
      arn      = aws_mskconnect_custom_plugin.this[0].arn
      revision = aws_mskconnect_custom_plugin.this[0].latest_revision
    }
  }

  log_delivery {
    worker_log_delivery {
      cloudwatch_logs {
        enabled   = local.create_cloudwatch_log_group
        log_group = local.create_cloudwatch_log_group ? module.cloudwatch_log_group[0].log_group_name : null
      }
    }
  }

  service_execution_role_arn = module.connector_role[0].role_arn
  worker_configuration {
    arn      = aws_mskconnect_worker_configuration.this[0].arn
    revision = aws_mskconnect_worker_configuration.this[0].latest_revision
  }

  tags = var.tags
}
