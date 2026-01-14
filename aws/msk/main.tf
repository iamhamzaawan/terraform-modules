# CloudWatch Log Group for MSK
module "cloudwatch_log_group" {
  source = "../cloudwatch-log-group"
  count  = local.create_cloudwatch_log_group ? 1 : 0

  name              = local.cloudwatch_log_group_name
  retention_in_days = var.cloudwatch_log_retention_in_days

  tags = var.tags
}

# MSK Cluster
resource "aws_msk_cluster" "this" {
  count = local.create_count

  cluster_name           = var.cluster_name
  kafka_version          = var.kafka_version
  number_of_broker_nodes = var.number_of_broker_nodes

  broker_node_group_info {
    instance_type   = var.broker_node_group_info.instance_type
    ebs_volume_size = var.broker_node_group_info.ebs_volume_size
    client_subnets  = var.broker_node_group_info.client_subnets
    security_groups  = var.broker_node_group_info.security_groups

    dynamic "storage_info" {
      for_each = lookup(var.broker_node_group_info, "storage_info", null) != null ? [var.broker_node_group_info.storage_info] : []
      content {
        dynamic "ebs_storage_info" {
          for_each = lookup(storage_info.value, "ebs_storage_info", null) != null ? [storage_info.value.ebs_storage_info] : []
          content {
            volume_size = ebs_storage_info.value.volume_size

            dynamic "provisioned_throughput" {
              for_each = lookup(ebs_storage_info.value, "provisioned_throughput", null) != null ? [ebs_storage_info.value.provisioned_throughput] : []
              content {
                enabled           = provisioned_throughput.value.enabled
                volume_throughput = provisioned_throughput.value.volume_throughput
              }
            }
          }
        }
      }
    }
  }

  dynamic "encryption_info" {
    for_each = [var.encryption_info]
    content {
      encryption_at_rest_kms_key_id = lookup(encryption_info.value, "encryption_at_rest_kms_key_id", null)

      dynamic "encryption_in_transit" {
        for_each = lookup(encryption_info.value, "encryption_in_transit", null) != null ? [encryption_info.value.encryption_in_transit] : []
        content {
          client_broker = lookup(encryption_in_transit.value, "client_broker", "TLS")
          in_cluster    = lookup(encryption_in_transit.value, "in_cluster", true)
        }
      }
    }
  }

  enhanced_monitoring = var.enhanced_monitoring

  dynamic "client_authentication" {
    for_each = var.client_authentication != null ? [var.client_authentication] : []
    content {
      dynamic "sasl" {
        for_each = lookup(client_authentication.value, "sasl", null) != null ? [client_authentication.value.sasl] : []
        content {
          iam = lookup(sasl.value, "iam", false)

          dynamic "scram" {
            for_each = lookup(sasl.value, "scram", null) != null ? [sasl.value.scram] : []
            content {
              enabled = scram.value.enabled
            }
          }
        }
      }

      dynamic "tls" {
        for_each = lookup(client_authentication.value, "tls", null) != null ? [client_authentication.value.tls] : []
        content {
          certificate_authority_arns = lookup(tls.value, "certificate_authority_arns", [])
        }
      }

      unauthenticated = lookup(client_authentication.value, "unauthenticated", false)
    }
  }

  dynamic "configuration_info" {
    for_each = var.configuration_info != null ? [var.configuration_info] : []
    content {
      arn      = configuration_info.value.arn
      revision = configuration_info.value.revision
    }
  }

  dynamic "logging_info" {
    for_each = var.logging_info != null ? [var.logging_info] : []
    content {
      dynamic "broker_logs" {
        for_each = lookup(logging_info.value, "broker_logs", null) != null ? [logging_info.value.broker_logs] : []
        content {
          dynamic "cloudwatch_logs" {
            for_each = lookup(broker_logs.value, "cloudwatch_logs", null) != null ? [broker_logs.value.cloudwatch_logs] : []
            content {
              enabled   = cloudwatch_logs.value.enabled
              log_group = local.create_cloudwatch_log_group ? module.cloudwatch_log_group[0].log_group_name : lookup(cloudwatch_logs.value, "log_group", null)
            }
          }

          dynamic "firehose" {
            for_each = lookup(broker_logs.value, "firehose", null) != null ? [broker_logs.value.firehose] : []
            content {
              enabled         = firehose.value.enabled
              delivery_stream = lookup(firehose.value, "delivery_stream", null)
            }
          }

          dynamic "s3" {
            for_each = lookup(broker_logs.value, "s3", null) != null ? [broker_logs.value.s3] : []
            content {
              enabled = s3.value.enabled
              bucket  = lookup(s3.value, "bucket", null)
              prefix  = lookup(s3.value, "prefix", null)
            }
          }
        }
      }
    }
  }

  dynamic "open_monitoring" {
    for_each = var.open_monitoring != null ? [var.open_monitoring] : []
    content {
      dynamic "prometheus" {
        for_each = lookup(open_monitoring.value, "prometheus", null) != null ? [open_monitoring.value.prometheus] : []
        content {
          dynamic "jmx_exporter" {
            for_each = lookup(prometheus.value, "jmx_exporter", null) != null ? [prometheus.value.jmx_exporter] : []
            content {
              enabled_in_broker = jmx_exporter.value.enabled_in_broker
            }
          }

          dynamic "node_exporter" {
            for_each = lookup(prometheus.value, "node_exporter", null) != null ? [prometheus.value.node_exporter] : []
            content {
              enabled_in_broker = node_exporter.value.enabled_in_broker
            }
          }
        }
      }
    }
  }

  tags = var.tags
}
