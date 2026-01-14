variable "create" {
  description = "Whether to create MSK connector"
  type        = bool
  default     = true
}

variable "name" {
  description = "Connector name"
  type        = string
}

variable "kafka_cluster_name" {
  description = "Kafka cluster name"
  type        = string
}

variable "kafkaconnect_version" {
  description = "Kafka Connect version"
  type        = string
  default     = "2.7.1"
}

variable "connector_configuration" {
  description = "Connector configuration map"
  type        = map(string)
}

variable "properties_file_content" {
  description = "Worker configuration properties file content"
  type        = string
}

variable "connector_plugin_bucket_arn" {
  description = "S3 bucket ARN for connector plugin"
  type        = string
}

variable "connector_plugin_key" {
  description = "S3 bucket key (path) for connector plugin"
  type        = string
}

variable "subnets" {
  description = "List of subnets where connector should be deployed"
  type        = list(string)
}

variable "security_group_id" {
  description = "Security group ID for connector"
  type        = string
}

variable "capacity" {
  description = "Connector capacity configuration"
  type = object({
    mcu_count    = optional(number, 2)
    worker_count = optional(number, 1)
  })
  default = {
    mcu_count    = 2
    worker_count = 1
  }
}

variable "create_cloudwatch_log_group" {
  description = "Whether to create CloudWatch log group"
  type        = bool
  default     = true
}

variable "cloudwatch_log_retention_in_days" {
  description = "CloudWatch log retention in days"
  type        = number
  default     = 60
}

variable "kafka_topics" {
  description = "List of Kafka topics the connector needs access to"
  type        = list(string)
  default     = []
}

variable "kafka_groups" {
  description = "List of Kafka consumer groups the connector needs access to"
  type        = list(string)
  default     = []
}

variable "tags" {
  description = "Map of tags to assign to resources"
  type        = map(string)
  default     = {}
}
