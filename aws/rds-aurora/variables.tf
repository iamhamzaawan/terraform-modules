variable "create" {
  description = "Whether to create the Aurora cluster"
  type        = bool
  default     = true
}

variable "name" {
  description = "Name of the Aurora cluster"
  type        = string
}

variable "cluster_id" {
  description = "ID of an existing Aurora cluster to use. If provided, the cluster will not be created by this module"
  type        = string
  default     = null
}

variable "engine" {
  description = "Aurora engine type (aurora, aurora-mysql, aurora-postgresql)"
  type        = string
}

variable "engine_version" {
  description = "Aurora engine version"
  type        = string
}

variable "serverlessv2_scaling_configuration" {
  description = "Serverless v2 scaling configuration"
  type = object({
    max_capacity = number
    min_capacity = number
  })
  default = null
}

variable "instance_class" {
  description = "Instance class for Aurora instances"
  type        = string
}

variable "instances" {
  description = "Map of Aurora instance configurations"
  type = map(object({
    identifier                 = optional(string)
    instance_class             = optional(string)
    auto_minor_version_upgrade = optional(bool)
    promotion_tier             = optional(number)
  }))
  default = {}
}

variable "availability_zones" {
  description = "List of availability zones"
  type        = list(string)
}

variable "vpc_id" {
  description = "VPC ID"
  type        = string
}

variable "db_subnet_group_name" {
  description = "Name of the DB subnet group"
  type        = string
}

variable "create_security_group" {
  description = "Whether to create a security group"
  type        = bool
  default     = true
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

variable "database_name" {
  description = "Name of the database"
  type        = string
  default     = null
}

variable "master_username" {
  description = "Master username"
  type        = string
  default     = "admin"
}

variable "manage_master_user_password" {
  description = "Whether to manage master user password in AWS Secrets Manager"
  type        = bool
  default     = false
}

variable "master_password" {
  description = "Master password. Required if manage_master_user_password is false"
  type        = string
  default     = null
  sensitive   = true
}

variable "port" {
  description = "Database port"
  type        = number
  default     = 5432
}

variable "storage_encrypted" {
  description = "Whether to encrypt storage"
  type        = bool
  default     = true
}

variable "kms_key_id" {
  description = "KMS key ID for encryption"
  type        = string
  default     = null
}

variable "backup_retention_period" {
  description = "Backup retention period in days"
  type        = number
  default     = 7
}

variable "preferred_backup_window" {
  description = "Preferred backup window (e.g., '01:00-03:00')"
  type        = string
  default     = null
}

variable "preferred_maintenance_window" {
  description = "Preferred maintenance window (e.g., 'mon:03:00-mon:04:00')"
  type        = string
  default     = null
}

variable "auto_minor_version_upgrade" {
  description = "Whether to enable automatic minor version upgrade"
  type        = bool
  default     = true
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

variable "deletion_protection" {
  description = "Whether to enable deletion protection"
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

variable "db_cluster_parameter_group_name" {
  description = "Name of the DB cluster parameter group"
  type        = string
  default     = null
}

variable "db_parameter_group_name" {
  description = "Name of the DB parameter group"
  type        = string
  default     = null
}

variable "tags" {
  description = "Map of tags to assign to the Aurora cluster"
  type        = map(string)
  default     = {}
}

