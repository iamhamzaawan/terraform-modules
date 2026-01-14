variable "create" {
  description = "Whether to create the SNS topic"
  type        = bool
  default     = true
}

variable "name" {
  description = "Name of the SNS topic"
  type        = string
}

variable "display_name" {
  description = "Display name for the SNS topic"
  type        = string
  default     = null
}

variable "fifo_topic" {
  description = "Whether to create a FIFO topic"
  type        = bool
  default     = false
}

variable "content_based_deduplication" {
  description = "Enable content-based deduplication for FIFO topics"
  type        = bool
  default     = false
}

variable "kms_master_key_id" {
  description = "KMS key ID for encryption. If not provided, uses default AWS managed key"
  type        = string
  default     = null
}

variable "delivery_policy" {
  description = "JSON string of the delivery policy"
  type        = string
  default     = null
}

variable "policy" {
  description = "JSON string of the topic policy"
  type        = string
  default     = null
}

variable "tags" {
  description = "Map of tags to assign to the SNS topic"
  type        = map(string)
  default     = {}
}

