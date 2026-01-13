variable "create" {
  description = "Whether to create the S3 bucket"
  type        = bool
  default     = true
}

variable "bucket" {
  description = "Name of the S3 bucket"
  type        = string
}

variable "block_public_acls" {
  description = "Whether Amazon S3 should block public ACLs for this bucket"
  type        = bool
  default     = true
}

variable "block_public_policy" {
  description = "Whether Amazon S3 should block public bucket policies for this bucket"
  type        = bool
  default     = true
}

variable "ignore_public_acls" {
  description = "Whether Amazon S3 should ignore public ACLs for this bucket"
  type        = bool
  default     = true
}

variable "restrict_public_buckets" {
  description = "Whether Amazon S3 should restrict public bucket policies for this bucket"
  type        = bool
  default     = true
}

variable "attach_deny_insecure_transport_policy" {
  description = "Whether to attach a policy that denies insecure transport (HTTP)"
  type        = bool
  default     = false
}

variable "server_side_encryption_configuration" {
  description = "Map containing server-side encryption configuration"
  type = object({
    rule = object({
      apply_server_side_encryption_by_default = object({
        sse_algorithm     = string
        kms_master_key_id = optional(string)
      })
      bucket_key_enabled = optional(bool)
    })
  })
  default = {
    rule = {
      apply_server_side_encryption_by_default = {
        sse_algorithm = "AES256"
      }
    }
  }
}

variable "versioning" {
  description = "Map containing versioning configuration"
  type = object({
    enabled    = optional(bool)
    mfa_delete = optional(bool)
  })
  default = {
    enabled = false
  }
}

variable "logging" {
  description = "Map containing access logging configuration"
  type = object({
    target_bucket = string
    target_prefix = optional(string)
  })
  default = null
}

variable "cors_rule" {
  description = "List of maps containing CORS configuration"
  type = list(object({
    allowed_headers = optional(list(string))
    allowed_methods = list(string)
    allowed_origins = list(string)
    expose_headers  = optional(list(string))
    max_age_seconds = optional(number)
  }))
  default = []
}

variable "lifecycle_rule" {
  description = "List of maps containing lifecycle configuration"
  type = list(object({
    id                                     = string
    enabled                                = optional(bool)
    abort_incomplete_multipart_upload_days = optional(number)
    expiration                             = optional(object({
      date                         = optional(string)
      days                         = optional(number)
      expired_object_delete_marker = optional(bool)
    }))
    filter = optional(object({
      and                    = optional(object({
        prefix                   = optional(string)
        tags                     = optional(map(string))
        object_size_greater_than = optional(number)
        object_size_less_than    = optional(number)
      }))
      object_size_greater_than = optional(number)
      object_size_less_than    = optional(number)
      prefix                   = optional(string)
      tag                      = optional(object({
        key   = string
        value = string
      }))
    }))
    noncurrent_version_expiration = optional(object({
      days                         = optional(number)
      newer_noncurrent_versions   = optional(number)
      noncurrent_days              = optional(number)
    }))
    noncurrent_version_transition = optional(list(object({
      days          = number
      storage_class = string
    })))
    transition = optional(list(object({
      date          = optional(string)
      days          = optional(number)
      storage_class = string
    })))
  }))
  default = []
}

variable "attach_elb_log_delivery_policy" {
  description = "Whether to attach ELB log delivery policy"
  type        = bool
  default     = false
}

variable "attach_access_log_delivery_policy" {
  description = "Whether to attach access log delivery policy"
  type        = bool
  default     = false
}

variable "attach_lb_log_delivery_policy" {
  description = "Whether to attach load balancer log delivery policy"
  type        = bool
  default     = false
}

variable "access_log_delivery_policy_source_accounts" {
  description = "List of AWS account IDs allowed to deliver access logs"
  type        = list(string)
  default     = []
}

variable "bucket_policy_statements" {
  description = "List of IAM policy statements for the bucket policy. These will be combined with auto-generated policies (log delivery, deny insecure transport, etc.)"
  type = list(object({
    Sid       = optional(string)
    Effect    = string
    Principal = optional(any)
    Action    = optional(list(string))
    Resource  = optional(string)
    Condition = optional(any)
  }))
  default = []
}

variable "tags" {
  description = "Map of tags to assign to the bucket"
  type        = map(string)
  default     = {}
}

