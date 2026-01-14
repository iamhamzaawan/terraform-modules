variable "create" {
  description = "Whether to create the RDS instance"
  type        = bool
  default     = true
}

variable "identifier" {
  description = "Identifier for the RDS instance"
  type        = string
}

variable "replicas" {
  description = "Map of replica configurations to create. Key is used as identifier suffix"
  type = map(object({
    identifier_suffix        = optional(string)
    instance_class           = optional(string)
    allocated_storage         = optional(number)
    max_allocated_storage     = optional(number)
    multi_az                 = optional(bool)
    auto_minor_version_upgrade = optional(bool)
    create_db_parameter_group = optional(bool)
    parameters                = optional(list(object({
      name         = string
      value        = string
      apply_method = optional(string)
    })), [])
  }))
  default = {}
}

variable "db_subnet_group_name" {
  description = "Name of the DB subnet group"
  type        = string
}

variable "create_random_password" {
  description = "Whether to create a random password for the master user"
  type        = bool
  default     = true
}

variable "password" {
  description = "Password for the master user. Required if create_random_password is false"
  type        = string
  default     = null
  sensitive   = true
}

variable "engine" {
  description = "Database engine type"
  type        = string
}

variable "engine_version" {
  description = "Database engine version"
  type        = string
}

variable "family" {
  description = "DB parameter group family"
  type        = string
}

variable "major_engine_version" {
  description = "Major engine version"
  type        = string
}

variable "instance_class" {
  description = "Instance class for the RDS instance"
  type        = string
}

variable "allocated_storage" {
  description = "Allocated storage in GB"
  type        = number
  default     = 20
}

variable "max_allocated_storage" {
  description = "Maximum allocated storage in GB for autoscaling"
  type        = number
  default     = null
}

variable "storage_encrypted" {
  description = "Whether to encrypt storage"
  type        = bool
  default     = true
}

variable "storage_type" {
  description = "Storage type (gp2, gp3, io1, io2, standard)"
  type        = string
  default     = "gp3"
}

variable "kms_key_id" {
  description = "KMS key ID for encryption"
  type        = string
  default     = null
}

variable "db_name" {
  description = "Name of the database"
  type        = string
  default     = null
}

variable "username" {
  description = "Master username"
  type        = string
  default     = "admin"
}

variable "port" {
  description = "Database port"
  type        = number
  default     = 5432
}

variable "multi_az" {
  description = "Whether to enable Multi-AZ deployment"
  type        = bool
  default     = false
}

variable "create_security_group" {
  description = "Whether to create a security group"
  type        = bool
  default     = true
}

variable "vpc_id" {
  description = "VPC ID (required if create_security_group is true)"
  type        = string
  default     = null
}

variable "vpc_security_group_ids" {
  description = "List of VPC security group IDs"
  type        = list(string)
  default     = []
}

variable "security_group_ingress_rules" {
  description = "List of predefined ingress rules to create by name (e.g., ['postgresql-tcp', 'mysql-tcp'])"
  type        = list(string)
  default     = []
}

variable "security_group_ingress_cidr_blocks" {
  description = "List of IPv4 CIDR ranges to use on all ingress rules"
  type        = list(string)
  default     = []
}

variable "security_group_ingress_with_cidr_blocks" {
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

variable "security_group_ingress_with_source_security_group_id" {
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


variable "replica_security_group_ingress_rules" {
  description = "List of predefined ingress rules for replica security group"
  type        = list(string)
  default     = []
}

variable "replica_security_group_ingress_cidr_blocks" {
  description = "List of IPv4 CIDR ranges to use on all replica security group ingress rules"
  type        = list(string)
  default     = []
}

variable "replica_security_group_ingress_with_cidr_blocks" {
  description = "List of ingress rules for replica security group where 'cidr_blocks' is used"
  type = list(object({
    from_port   = number
    to_port     = number
    protocol    = string
    description = optional(string)
    cidr_blocks = string
  }))
  default = []
}

variable "replica_security_group_ingress_with_source_security_group_id" {
  description = "List of ingress rules for replica security group where 'source_security_group_id' is used"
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

variable "allow_major_version_upgrade" {
  description = "Whether to allow major version upgrade"
  type        = bool
  default     = false
}

variable "auto_minor_version_upgrade" {
  description = "Whether to enable automatic minor version upgrade"
  type        = bool
  default     = true
}

variable "apply_immediately" {
  description = "Whether to apply changes immediately"
  type        = bool
  default     = false
}

variable "maintenance_window" {
  description = "Maintenance window (e.g., 'mon:03:00-mon:04:00')"
  type        = string
  default     = null
}

variable "backup_window" {
  description = "Backup window (e.g., '03:00-04:00')"
  type        = string
  default     = null
}

variable "backup_retention_period" {
  description = "Backup retention period in days"
  type        = number
  default     = 7
}

variable "enabled_cloudwatch_logs_exports" {
  description = "List of log types to export to CloudWatch"
  type        = list(string)
  default     = []
}

variable "create_cloudwatch_log_group" {
  description = "Whether to create CloudWatch log group"
  type        = bool
  default     = false
}

variable "skip_final_snapshot" {
  description = "Whether to skip final snapshot on deletion"
  type        = bool
  default     = false
}

variable "final_snapshot_identifier" {
  description = "Identifier for the final snapshot"
  type        = string
  default     = null
}

variable "deletion_protection" {
  description = "Whether to enable deletion protection"
  type        = bool
  default     = false
}

variable "performance_insights_enabled" {
  description = "Whether to enable Performance Insights"
  type        = bool
  default     = false
}

variable "performance_insights_retention_period" {
  description = "Performance Insights retention period in days"
  type        = number
  default     = 7
}

variable "create_monitoring_role" {
  description = "Whether to create IAM role for enhanced monitoring"
  type        = bool
  default     = false
}

variable "monitoring_interval" {
  description = "Enhanced monitoring interval in seconds"
  type        = number
  default     = 0
}

variable "monitoring_role_name" {
  description = "Name of the monitoring IAM role"
  type        = string
  default     = null
}

variable "parameters" {
  description = "List of DB parameter maps to apply"
  type = list(object({
    name         = string
    value        = string
    apply_method = optional(string)
  }))
  default = []
}

variable "options" {
  description = "List of DB option maps to apply"
  type = list(object({
    option_name = string
    option_settings = optional(list(object({
      name  = string
      value = string
    })))
  }))
  default = []
}

variable "ca_cert_identifier" {
  description = "CA certificate identifier"
  type        = string
  default     = null
}

variable "tags" {
  description = "Map of tags to assign to the RDS instance"
  type        = map(string)
  default     = {}
}

variable "db_instance_tags" {
  description = "Map of tags to assign only to the DB instance"
  type        = map(string)
  default     = {}
}

