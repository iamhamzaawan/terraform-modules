variable "create" {
  description = "Whether to create the ECR repository"
  type        = bool
  default     = true
}

variable "repository_name" {
  description = "Name of the ECR repository"
  type        = string
}

variable "image_tag_mutability" {
  description = "The tag mutability setting for the repository. Must be one of: MUTABLE or IMMUTABLE"
  type        = string
  default     = "IMMUTABLE"
  validation {
    condition     = contains(["MUTABLE", "IMMUTABLE"], var.image_tag_mutability)
    error_message = "image_tag_mutability must be either MUTABLE or IMMUTABLE."
  }
}

variable "scan_on_push" {
  description = "Indicates whether images are scanned after being pushed to the repository"
  type        = bool
  default     = true
}

variable "encryption_type" {
  description = "The encryption type to use for the repository. Valid values are AES256 or KMS"
  type        = string
  default     = "AES256"
  validation {
    condition     = contains(["AES256", "KMS"], var.encryption_type)
    error_message = "encryption_type must be either AES256 or KMS."
  }
}

variable "kms_key" {
  description = "The KMS key to use when encryption_type is KMS. If not specified, uses the default AWS managed key for ECR"
  type        = string
  default     = null
}

variable "create_lifecycle_policy" {
  description = "Whether to create a lifecycle policy for the repository"
  type        = bool
  default     = false
}

variable "lifecycle_policy" {
  description = "The policy document for the lifecycle policy. This is a JSON document"
  type        = string
  default     = null
}

variable "repository_policy_statements" {
  description = "List of IAM policy statements for the repository policy"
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

variable "repository_read_access_arns" {
  description = "List of ARNs that should have read access to the repository. This will automatically create policy statements."
  type        = list(string)
  default     = []
}

variable "repository_read_write_access_arns" {
  description = "List of ARNs that should have read/write access to the repository. This will automatically create policy statements."
  type        = list(string)
  default     = []
}

variable "repository_lambda_read_access_arns" {
  description = "List of Lambda function ARNs that should have read access to the repository. This will automatically create policy statements with appropriate conditions."
  type        = list(string)
  default     = []
}

variable "tags" {
  description = "Map of tags to assign to the repository"
  type        = map(string)
  default     = {}
}

