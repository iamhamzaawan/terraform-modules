variable "create" {
  description = "Whether to create the SSM parameter"
  type        = bool
  default     = true
}

variable "name" {
  description = "Name of the SSM parameter"
  type        = string
}

variable "description" {
  description = "Description of the SSM parameter"
  type        = string
  default     = null
}

variable "type" {
  description = "Type of SSM parameter (String, StringList, SecureString)"
  type        = string
  default     = "String"
  validation {
    condition     = contains(["String", "StringList", "SecureString"], var.type)
    error_message = "Type must be one of: String, StringList, SecureString"
  }
}

variable "value" {
  description = "Value of the SSM parameter"
  type        = string
  sensitive   = true
}

variable "tier" {
  description = "Parameter tier (Standard, Advanced, Intelligent-Tiering)"
  type        = string
  default     = "Standard"
  validation {
    condition     = contains(["Standard", "Advanced", "Intelligent-Tiering"], var.tier)
    error_message = "Tier must be one of: Standard, Advanced, Intelligent-Tiering"
  }
}

variable "key_id" {
  description = "KMS key ID for SecureString type. If not provided, uses default AWS managed key"
  type        = string
  default     = null
}

variable "tags" {
  description = "Map of tags to assign to the SSM parameter"
  type        = map(string)
  default     = {}
}

