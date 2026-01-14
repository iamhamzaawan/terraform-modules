variable "create" {
  description = "Whether to create CloudTrail resources"
  type        = bool
  default     = true
}

variable "name" {
  description = "Name of the CloudTrail"
  type        = string
}

variable "s3_bucket_name" {
  description = "Name of the S3 bucket for CloudTrail logs"
  type        = string
  default     = null
}

variable "s3_bucket_arn" {
  description = "ARN of an existing S3 bucket for CloudTrail logs"
  type        = string
  default     = null
}

variable "s3_key_prefix" {
  description = "S3 key prefix for CloudTrail logs"
  type        = string
  default     = null
}

variable "enable_logging" {
  description = "Whether to enable logging"
  type        = bool
  default     = true
}

variable "include_global_service_events" {
  description = "Whether to include global service events"
  type        = bool
  default     = true
}

variable "is_multi_region_trail" {
  description = "Whether to create a multi-region trail"
  type        = bool
  default     = true
}

variable "enable_log_file_validation" {
  description = "Whether to enable log file validation"
  type        = bool
  default     = true
}

variable "cloud_watch_logs_group_name" {
  description = "Name of the CloudWatch log group"
  type        = string
  default     = null
}

variable "cloud_watch_logs_role_arn" {
  description = "ARN of the IAM role for CloudWatch Logs"
  type        = string
  default     = null
}

variable "create_cloudwatch_logs_role" {
  description = "Whether to create the IAM role for CloudWatch Logs"
  type        = bool
  default     = true
}

variable "kms_key_id" {
  description = "KMS key ID for encrypting CloudTrail logs"
  type        = string
  default     = null
}

variable "event_selector" {
  description = "Event selector for CloudTrail"
  type = list(object({
    read_write_type                 = optional(string)
    include_management_events        = optional(bool, true)
    exclude_management_event_sources = optional(list(string), [])
    data_resource = optional(list(object({
      type   = string
      values = list(string)
    })), [])
  }))
  default = []
}

variable "insight_selector" {
  description = "Insight selector for CloudTrail"
  type        = list(string)
  default     = []
}

variable "s3_bucket_logging_target_bucket" {
  description = "S3 bucket for logging the CloudTrail S3 bucket"
  type        = string
  default     = null
}

variable "s3_bucket_logging_target_prefix" {
  description = "S3 key prefix for logging the CloudTrail S3 bucket"
  type        = string
  default     = null
}

variable "tags" {
  description = "Map of tags to assign to resources"
  type        = map(string)
  default     = {}
}
