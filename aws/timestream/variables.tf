variable "create" {
  description = "Whether to create Timestream resources"
  type        = bool
  default     = true
}

variable "name" {
  description = "Name of the Timestream InfluxDB instance"
  type        = string
}

variable "db_instance_type" {
  description = "Instance type for the Timestream InfluxDB instance"
  type        = string
}

variable "allocated_storage" {
  description = "Allocated storage in GB"
  type        = number
}

variable "deployment_type" {
  description = "Deployment type (SINGLE_AZ or MULTI_AZ)"
  type        = string
  default     = "SINGLE_AZ"
  validation {
    condition     = contains(["SINGLE_AZ", "MULTI_AZ"], var.deployment_type)
    error_message = "Deployment type must be either SINGLE_AZ or MULTI_AZ"
  }
}

variable "db_storage_type" {
  description = "Storage type (InfluxIOIncludedT1 or InfluxIOIncludedT2)"
  type        = string
  default     = "InfluxIOIncludedT1"
  validation {
    condition     = contains(["InfluxIOIncludedT1", "InfluxIOIncludedT2"], var.db_storage_type)
    error_message = "Storage type must be either InfluxIOIncludedT1 or InfluxIOIncludedT2"
  }
}

variable "bucket" {
  description = "S3 bucket name for Timestream"
  type        = string
}

variable "organization" {
  description = "Organization name"
  type        = string
}

variable "username" {
  description = "Username for the instance"
  type        = string
  default     = "admin"
}

variable "password" {
  description = "Password for the instance"
  type        = string
  sensitive   = true
}

variable "publicly_accessible" {
  description = "Whether the instance is publicly accessible"
  type        = bool
  default     = false
}

variable "vpc_security_group_ids" {
  description = "List of VPC security group IDs"
  type        = list(string)
}

variable "vpc_subnet_ids" {
  description = "List of VPC subnet IDs"
  type        = list(string)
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
  default     = "Security group for Timestream InfluxDB"
}

variable "allowed_security_group_ids" {
  description = "List of security group IDs allowed to access Timestream"
  type        = list(string)
  default     = []
}

variable "allowed_cidr_blocks" {
  description = "List of CIDR blocks allowed to access Timestream"
  type        = list(string)
  default     = []
}

variable "vpc_id" {
  description = "VPC ID (required if creating security group)"
  type        = string
  default     = null
}

variable "port" {
  description = "Port number for Timestream InfluxDB"
  type        = number
  default     = 8086
}

variable "tags" {
  description = "Map of tags to assign to resources"
  type        = map(string)
  default     = {}
}
