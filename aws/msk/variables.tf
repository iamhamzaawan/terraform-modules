variable "create" {
  description = "Whether to create MSK cluster"
  type        = bool
  default     = true
}

variable "cluster_name" {
  description = "Name of the MSK cluster"
  type        = string
}

variable "kafka_version" {
  description = "Kafka version"
  type        = string
}

variable "number_of_broker_nodes" {
  description = "Number of broker nodes"
  type        = number
}

variable "broker_node_group_info" {
  description = "Broker node group information"
  type = object({
    instance_type   = string
    ebs_volume_size = number
    client_subnets  = list(string)
    security_groups = list(string)
    storage_info = optional(object({
      ebs_storage_info = optional(object({
        provisioned_throughput = optional(object({
          enabled           = bool
          volume_throughput = number
        }), null)
        volume_size = number
      }), null)
    }), null)
  })
}

variable "encryption_info" {
  description = "Encryption information"
  type = object({
    encryption_at_rest_kms_key_id = optional(string)
    encryption_in_transit = optional(object({
      client_broker = optional(string, "TLS")
      in_cluster    = optional(bool, true)
    }), {})
  })
  default = {
    encryption_in_transit = {
      client_broker = "TLS"
      in_cluster    = true
    }
  }
}

variable "enhanced_monitoring" {
  description = "Enhanced monitoring level (DEFAULT, PER_BROKER, PER_TOPIC_PER_BROKER, PER_TOPIC_PER_PARTITION)"
  type        = string
  default     = "DEFAULT"
  validation {
    condition     = contains(["DEFAULT", "PER_BROKER", "PER_TOPIC_PER_BROKER", "PER_TOPIC_PER_PARTITION"], var.enhanced_monitoring)
    error_message = "Enhanced monitoring must be one of: DEFAULT, PER_BROKER, PER_TOPIC_PER_BROKER, PER_TOPIC_PER_PARTITION"
  }
}

variable "client_authentication" {
  description = "Client authentication configuration"
  type = object({
    sasl = optional(object({
      iam   = optional(bool, false)
      scram = optional(object({
        enabled = bool
      }), null)
    }), null)
    tls = optional(object({
      certificate_authority_arns = optional(list(string), [])
    }), null)
    unauthenticated = optional(bool, false)
  })
  default = {}
}

variable "configuration_info" {
  description = "Configuration information"
  type = object({
    arn      = optional(string)
    revision = optional(number)
  })
  default = null
}

variable "logging_info" {
  description = "Logging information"
  type = object({
    broker_logs = optional(object({
      cloudwatch_logs = optional(object({
        enabled   = bool
        log_group = optional(string)
      }), null)
      firehose = optional(object({
        enabled         = bool
        delivery_stream = optional(string)
      }), null)
      s3 = optional(object({
        enabled = bool
        bucket  = optional(string)
        prefix  = optional(string)
      }), null)
    }), null)
  })
  default = null
}

variable "open_monitoring" {
  description = "Open monitoring configuration"
  type = object({
    prometheus = optional(object({
      jmx_exporter = optional(object({
        enabled_in_broker = bool
      }), null)
      node_exporter = optional(object({
        enabled_in_broker = bool
      }), null)
    }), null)
  })
  default = null
}

variable "create_cloudwatch_log_group" {
  description = "Whether to create CloudWatch log group for MSK (if logging is enabled and log_group is not specified)"
  type        = bool
  default     = true
}

variable "cloudwatch_log_group_name" {
  description = "Name of the CloudWatch log group (if creating one)"
  type        = string
  default     = null
}

variable "cloudwatch_log_retention_in_days" {
  description = "CloudWatch log retention in days"
  type        = number
  default     = 7
}

variable "tags" {
  description = "Map of tags to assign to resources"
  type        = map(string)
  default     = {}
}
