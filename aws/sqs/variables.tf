variable "create" {
  description = "Whether to create SQS resources"
  type        = bool
  default     = true
}

variable "name" {
  description = "Name of the SQS queue"
  type        = string
}

variable "fifo_queue" {
  description = "Whether to create a FIFO queue"
  type        = bool
  default     = false
}

variable "content_based_deduplication" {
  description = "Enables content-based deduplication for FIFO queues"
  type        = bool
  default     = false
}

variable "deduplication_scope" {
  description = "Specifies whether message deduplication occurs at the message group or queue level"
  type        = string
  default     = null
}

variable "fifo_throughput_limit" {
  description = "Specifies whether the FIFO queue throughput quota applies to the entire queue or per message group"
  type        = string
  default     = null
}

variable "visibility_timeout_seconds" {
  description = "Visibility timeout for the queue"
  type        = number
  default     = 30
}

variable "message_retention_seconds" {
  description = "Number of seconds to retain messages"
  type        = number
  default     = 345600 # 4 days
}

variable "max_receive_count" {
  description = "Maximum number of receives before moving to DLQ"
  type        = number
  default     = 3
}

variable "receive_wait_time_seconds" {
  description = "Long polling wait time in seconds"
  type        = number
  default     = 0
}

variable "delay_seconds" {
  description = "Delay in seconds before messages become available"
  type        = number
  default     = 0
}

variable "max_message_size" {
  description = "Maximum message size in bytes"
  type        = number
  default     = 262144 # 256 KB
}

variable "create_dlq" {
  description = "Whether to create a dead letter queue"
  type        = bool
  default     = false
}

variable "dlq_name" {
  description = "Name of the dead letter queue (if not provided, will be auto-generated)"
  type        = string
  default     = null
}

variable "dlq_max_receive_count" {
  description = "Maximum number of receives for DLQ"
  type        = number
  default     = 3
}

variable "create_queue_policy" {
  description = "Whether to create a queue policy"
  type        = bool
  default     = false
}

variable "queue_policy_statements" {
  description = "Map of queue policy statements"
  type = map(object({
    sid     = optional(string)
    effect  = string
    actions = list(string)
    principals = optional(list(object({
      type        = string
      identifiers = list(string)
    })), [])
    conditions = optional(list(object({
      test     = string
      variable = string
      values   = list(string)
    })), [])
    resources = optional(list(string), [])
  }))
  default = {}
}

variable "kms_master_key_id" {
  description = "KMS master key ID for encryption"
  type        = string
  default     = null
}

variable "kms_data_key_reuse_period_seconds" {
  description = "Length of time in seconds for which Amazon SQS can reuse a data key"
  type        = number
  default     = 300
}

variable "enable_server_side_encryption" {
  description = "Whether to enable server-side encryption"
  type        = bool
  default     = false
}

variable "redrive_allow_policy" {
  description = "JSON policy for redrive allow policy"
  type        = string
  default     = null
}

variable "redrive_policy" {
  description = "JSON policy for redrive policy"
  type        = string
  default     = null
}

variable "tags" {
  description = "Map of tags to assign to resources"
  type        = map(string)
  default     = {}
}
