variable "create" {
  description = "Whether to create the IAM role"
  type        = bool
  default     = true
}

variable "name" {
  description = "Name of the IAM role"
  type        = string
}

variable "name_prefix" {
  description = "Prefix for the IAM role name (alternative to name)"
  type        = string
  default     = null
}

variable "description" {
  description = "Description of the IAM role"
  type        = string
  default     = null
}

variable "assume_role_policy" {
  description = "Assume role policy document (JSON string). If not provided, will use assume_role_policy_statements"
  type        = string
  default     = null
}

variable "assume_role_policy_statements" {
  description = "List of assume role policy statements. Will be combined into a policy document"
  type = list(object({
    sid       = optional(string)
    effect    = string
    actions   = list(string)
    principals = object({
      type        = string
      identifiers  = list(string)
    })
    conditions = optional(list(object({
      test     = string
      variable = string
      values   = list(string)
    })), [])
  }))
  default = []
}

variable "managed_policy_arns" {
  description = "List of AWS managed policy ARNs to attach"
  type        = list(string)
  default     = []
}

variable "inline_policies" {
  description = "Map of inline policy names to policy documents (JSON strings)"
  type        = map(string)
  default     = {}
}

variable "policy_statements" {
  description = "List of policy statements to create as inline policies. Will be combined into a single policy named 'inline-policy'"
  type = list(object({
    sid       = optional(string)
    effect    = string
    actions   = list(string)
    resources = list(string)
    conditions = optional(list(object({
      test     = string
      variable = string
      values   = list(string)
    })), [])
  }))
  default = []
}

variable "tags" {
  description = "Map of tags to assign to the IAM role"
  type        = map(string)
  default     = {}
}

