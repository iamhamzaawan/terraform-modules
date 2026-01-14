variable "create" {
  description = "Whether to create AWS Backup resources"
  type        = bool
  default     = true
}

variable "vault_name" {
  description = "Name of the backup vault"
  type        = string
}

variable "vault_kms_key_arn" {
  description = "KMS key ARN for encrypting backups in the vault"
  type        = string
  default     = null
}

variable "plan_name" {
  description = "Name of the backup plan"
  type        = string
}

variable "rules" {
  description = "List of backup rules"
  type = list(object({
    name                     = string
    schedule                 = string
    target_vault_name        = optional(string)
    start_window             = optional(number, 60)
    completion_window        = optional(number, 180)
    enable_continuous_backup = optional(bool, false)
    lifecycle = optional(object({
      cold_storage_after = optional(number, 0)
      delete_after       = optional(number)
    }), null)
    recovery_point_tags = optional(map(string), {})
    copy_actions = optional(list(object({
      destination_vault_arn = string
      lifecycle = optional(object({
        cold_storage_after = optional(number, 0)
        delete_after       = optional(number)
      }), null)
    })), [])
  }))
  default = []
}

variable "selections" {
  description = "List of backup selections"
  type = list(object({
    name          = string
    resources     = optional(list(string), [])
    not_resources = optional(list(string), [])
    selection_tags = optional(list(object({
      type  = string
      key   = string
      value = string
    })), [])
    conditions = optional(object({
      string_equals = optional(list(object({
        key   = string
        value = string
      })), [])
      string_not_equals = optional(list(object({
        key   = string
        value = string
      })), [])
      string_like = optional(list(object({
        key   = string
        value = string
      })), [])
      string_not_like = optional(list(object({
        key   = string
        value = string
      })), [])
    }), null)
  }))
  default = []
}

variable "tags" {
  description = "Map of tags to assign to resources"
  type        = map(string)
  default     = {}
}
