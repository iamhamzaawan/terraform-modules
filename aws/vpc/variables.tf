variable "create" {
  description = "Whether to create the VPC"
  type        = bool
  default     = true
}

variable "name" {
  description = "Name of the VPC"
  type        = string
}

variable "cidr" {
  description = "CIDR block for the VPC"
  type        = string
}

variable "azs" {
  description = "List of availability zones"
  type        = list(string)
}

variable "private_subnets" {
  description = "List of private subnet CIDR blocks"
  type        = list(string)
  default     = []
}

variable "public_subnets" {
  description = "List of public subnet CIDR blocks"
  type        = list(string)
  default     = []
}

variable "database_subnets" {
  description = "List of database subnet CIDR blocks"
  type        = list(string)
  default     = []
}

variable "elasticache_subnets" {
  description = "List of ElastiCache subnet CIDR blocks"
  type        = list(string)
  default     = []
}

variable "intra_subnets" {
  description = "List of intra subnet CIDR blocks"
  type        = list(string)
  default     = []
}

variable "create_database_subnet_group" {
  description = "Whether to create a database subnet group"
  type        = bool
  default     = true
}

variable "create_elasticache_subnet_group" {
  description = "Whether to create an ElastiCache subnet group"
  type        = bool
  default     = true
}

variable "create_redshift_subnet_group" {
  description = "Whether to create a Redshift subnet group"
  type        = bool
  default     = false
}

variable "map_public_ip_on_launch" {
  description = "Whether to map public IP on launch for public subnets"
  type        = bool
  default     = true
}

variable "enable_nat_gateway" {
  description = "Whether to enable NAT Gateway"
  type        = bool
  default     = true
}

variable "single_nat_gateway" {
  description = "Whether to use a single NAT Gateway for all private subnets"
  type        = bool
  default     = false
}

variable "enable_dns_hostnames" {
  description = "Whether to enable DNS hostnames"
  type        = bool
  default     = true
}

variable "enable_dns_support" {
  description = "Whether to enable DNS support"
  type        = bool
  default     = true
}

variable "public_subnet_tags" {
  description = "Tags to apply to public subnets"
  type        = map(string)
  default     = {}
}

variable "private_subnet_tags" {
  description = "Tags to apply to private subnets"
  type        = map(string)
  default     = {}
}

variable "database_subnet_tags" {
  description = "Tags to apply to database subnets"
  type        = map(string)
  default     = {}
}

variable "elasticache_subnet_tags" {
  description = "Tags to apply to ElastiCache subnets"
  type        = map(string)
  default     = {}
}

variable "intra_subnet_tags" {
  description = "Tags to apply to intra subnets"
  type        = map(string)
  default     = {}
}

variable "tags" {
  description = "Map of tags to assign to the VPC"
  type        = map(string)
  default     = {}
}

