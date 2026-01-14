variable "create" {
  description = "Whether to create EC2 instance"
  type        = bool
  default     = true
}

variable "name" {
  description = "Name of the EC2 instance"
  type        = string
}

variable "ami" {
  description = "AMI ID to use for the instance"
  type        = string
}

variable "ignore_ami_changes" {
  description = "Whether to ignore changes to AMI"
  type        = bool
  default     = false
}

variable "instance_type" {
  description = "Instance type"
  type        = string
}

variable "key_name" {
  description = "Key pair name for SSH access"
  type        = string
  default     = null
}

variable "monitoring" {
  description = "Whether to enable detailed monitoring"
  type        = bool
  default     = false
}

variable "subnet_id" {
  description = "Subnet ID to launch the instance in"
  type        = string
}

variable "vpc_security_group_ids" {
  description = "List of security group IDs to attach"
  type        = list(string)
  default     = []
}

variable "create_security_group" {
  description = "Whether to create a security group"
  type        = bool
  default     = false
}

variable "security_group_name" {
  description = "Name of the security group (if creating one)"
  type        = string
  default     = null
}

variable "security_group_description" {
  description = "Description of the security group"
  type        = string
  default     = "Security group for EC2 instance"
}

variable "security_group_rules" {
  description = "Security group rules (using security-group module format)"
  type = object({
    ingress_rules = optional(list(string), [])
    ingress_rules_with_cidr = optional(list(object({
      from_port   = number
      to_port     = number
      protocol    = string
      cidr_blocks = list(string)
      description = optional(string)
    })), [])
    ingress_rules_with_source_security_group_id = optional(list(object({
      from_port                = number
      to_port                  = number
      protocol                 = string
      source_security_group_id = string
      description              = optional(string)
    })), [])
    egress_rules = optional(list(string), [])
    egress_rules_with_cidr = optional(list(object({
      from_port   = number
      to_port     = number
      protocol    = string
      cidr_blocks = list(string)
      description = optional(string)
    })), [])
  })
  default = {}
}

variable "vpc_id" {
  description = "VPC ID (required if creating security group)"
  type        = string
  default     = null
}

variable "associate_public_ip_address" {
  description = "Whether to associate a public IP address"
  type        = bool
  default     = false
}

variable "iam_instance_profile" {
  description = "IAM instance profile name or ARN"
  type        = string
  default     = null
}

variable "create_iam_instance_profile" {
  description = "Whether to create an IAM instance profile"
  type        = bool
  default     = false
}

variable "iam_role_name" {
  description = "IAM role name (if creating instance profile)"
  type        = string
  default     = null
}

variable "iam_role_arn" {
  description = "IAM role ARN (if creating instance profile)"
  type        = string
  default     = null
}

variable "assume_role_policy_statements" {
  description = "IAM assume role policy statements (if creating instance profile)"
  type = list(object({
    effect  = string
    actions = list(string)
    principals = optional(object({
      type        = string
      identifiers = list(string)
    }))
  }))
  default = []
}

variable "managed_policy_arns" {
  description = "List of managed policy ARNs to attach (if creating instance profile)"
  type        = list(string)
  default     = []
}

variable "inline_policy_statements" {
  description = "Inline policy statements (if creating instance profile)"
  type = map(object({
    effect    = string
    actions   = list(string)
    resources = list(string)
  }))
  default = {}
}

variable "root_block_device" {
  description = "Root block device configuration"
  type = list(object({
    volume_type           = optional(string, "gp3")
    volume_size           = optional(number, 8)
    iops                  = optional(number)
    throughput            = optional(number)
    encrypted             = optional(bool, true)
    kms_key_id            = optional(string)
    delete_on_termination = optional(bool, true)
  }))
  default = []
}

variable "ebs_block_device" {
  description = "EBS block device configurations"
  type = list(object({
    device_name           = string
    volume_type           = optional(string, "gp3")
    volume_size           = number
    iops                  = optional(number)
    throughput            = optional(number)
    encrypted             = optional(bool, true)
    kms_key_id            = optional(string)
    delete_on_termination = optional(bool, true)
    snapshot_id           = optional(string)
  }))
  default = []
}

variable "metadata_options" {
  description = "Metadata options for the instance"
  type = object({
    http_endpoint               = optional(string, "enabled")
    http_put_response_hop_limit = optional(number, 1)
    http_tokens                 = optional(string, "optional")
    instance_metadata_tags      = optional(string, "disabled")
  })
  default = {}
}

variable "enclave_options_enabled" {
  description = "Whether to enable Nitro Enclaves"
  type        = bool
  default     = false
}

variable "user_data" {
  description = "User data script"
  type        = string
  default     = null
}

variable "user_data_base64" {
  description = "Base64 encoded user data script"
  type        = string
  default     = null
}

variable "disable_api_termination" {
  description = "Whether to disable API termination"
  type        = bool
  default     = false
}

variable "instance_initiated_shutdown_behavior" {
  description = "Shutdown behavior (stop or terminate)"
  type        = string
  default     = "stop"
  validation {
    condition     = contains(["stop", "terminate"], var.instance_initiated_shutdown_behavior)
    error_message = "Shutdown behavior must be either stop or terminate"
  }
}

variable "placement_group" {
  description = "Placement group name"
  type        = string
  default     = null
}

variable "tenancy" {
  description = "Tenancy of the instance (default, dedicated, host)"
  type        = string
  default     = "default"
  validation {
    condition     = contains(["default", "dedicated", "host"], var.tenancy)
    error_message = "Tenancy must be one of: default, dedicated, host"
  }
}

variable "host_id" {
  description = "Dedicated host ID (if using host tenancy)"
  type        = string
  default     = null
}

variable "cpu_core_count" {
  description = "Number of CPU cores for the instance"
  type        = number
  default     = null
}

variable "cpu_threads_per_core" {
  description = "Number of CPU threads per core"
  type        = number
  default     = null
}

variable "tags" {
  description = "Map of tags to assign to the instance"
  type        = map(string)
  default     = {}
}

variable "volume_tags" {
  description = "Map of tags to assign to volumes"
  type        = map(string)
  default     = {}
}
