variable "create" {
  description = "Whether to create the security group"
  type        = bool
  default     = true
}

variable "name" {
  description = "Name of the security group"
  type        = string
}

variable "name_prefix" {
  description = "Creates a unique name beginning with the specified prefix"
  type        = string
  default     = null
}

variable "description" {
  description = "Description of the security group"
  type        = string
  default     = "Security group managed by Terraform"
}

variable "vpc_id" {
  description = "ID of the VPC where to create the security group"
  type        = string
}

variable "revoke_rules_on_delete" {
  description = "Instruct Terraform to revoke all of the Security Groups attached ingress and egress rules before deleting the rule itself"
  type        = bool
  default     = false
}

variable "ingress_rules" {
  description = "List of predefined ingress rules to create by name. See https://github.com/terraform-aws-modules/terraform-aws-security-group/blob/master/rules.tf for available rules"
  type        = list(string)
  default     = []
}

variable "ingress_cidr_blocks" {
  description = "List of IPv4 CIDR ranges to use on all ingress rules"
  type        = list(string)
  default     = []
}

variable "ingress_with_cidr_blocks" {
  description = "List of ingress rules to create where 'cidr_blocks' is used"
  type = list(object({
    from_port   = number
    to_port     = number
    protocol    = string
    description = optional(string)
    cidr_blocks = string
  }))
  default = []
}

variable "ingress_with_source_security_group_id" {
  description = "List of ingress rules to create where 'source_security_group_id' is used"
  type = list(object({
    rule                     = optional(string)
    from_port                = optional(number)
    to_port                  = optional(number)
    protocol                 = optional(string)
    description              = optional(string)
    source_security_group_id = string
  }))
  default = []
}

variable "egress_rules" {
  description = "List of predefined egress rules to create by name"
  type        = list(string)
  default     = []
}

variable "egress_cidr_blocks" {
  description = "List of IPv4 CIDR ranges to use on all egress rules"
  type        = list(string)
  default     = []
}

variable "egress_with_cidr_blocks" {
  description = "List of egress rules to create where 'cidr_blocks' is used"
  type = list(object({
    from_port   = number
    to_port     = number
    protocol    = string
    description = optional(string)
    cidr_blocks = string
  }))
  default = []
}

variable "egress_with_source_security_group_id" {
  description = "List of egress rules to create where 'source_security_group_id' is used"
  type = list(object({
    rule                     = optional(string)
    from_port                = optional(number)
    to_port                  = optional(number)
    protocol                 = optional(string)
    description              = optional(string)
    source_security_group_id = string
  }))
  default = []
}

variable "tags" {
  description = "Map of tags to assign to the security group"
  type        = map(string)
  default     = {}
}

