variable "create" {
  description = "Whether to create Secrets Manager resources"
  type        = bool
  default     = true
}

variable "secrets" {
  description = "Map of secrets to create"
  type = map(object({
    name                    = string
    description             = optional(string)
    recovery_window_in_days = optional(number, 30)
    kms_key_id              = optional(string)
    rotation_enabled       = optional(bool, false)
    rotation_lambda_arn     = optional(string)
    rotation_rules = optional(object({
      automatically_after_days = number
      duration                 = optional(string)
      schedule_expression      = optional(string)
    }))
    policy = optional(string)
    value  = optional(string)
    secret_binary = optional(string)
    tags   = optional(map(string), {})
  }))
  default = {}
}

variable "tags" {
  description = "Map of tags to assign to all secrets"
  type        = map(string)
  default     = {}
}
