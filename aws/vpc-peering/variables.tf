variable "create" {
  description = "Whether to create VPC peering resources"
  type        = bool
  default     = true
}

variable "peering_type" {
  description = "Type of peering connection (requester or accepter)"
  type        = string
  validation {
    condition     = contains(["requester", "accepter"], var.peering_type)
    error_message = "Peering type must be either 'requester' or 'accepter'"
  }
}

# Requester variables
variable "vpc_id" {
  description = "VPC ID of the requester (for requester type)"
  type        = string
  default     = null
}

variable "peer_vpc_id" {
  description = "VPC ID of the peer (for requester type)"
  type        = string
  default     = null
}

variable "peer_owner_id" {
  description = "AWS account ID of the peer VPC owner (for requester type)"
  type        = string
  default     = null
}

variable "peer_region" {
  description = "Region of the peer VPC (for requester type, defaults to current region)"
  type        = string
  default     = null
}

# Accepter variables
variable "peering_connection_id" {
  description = "VPC peering connection ID (for accepter type)"
  type        = string
  default     = null
}

variable "auto_accept" {
  description = "Whether to automatically accept the peering connection (for accepter type)"
  type        = bool
  default     = true
}

# Common variables
variable "peering_subnet" {
  description = "CIDR block of the peer VPC subnet for route table configuration"
  type        = string
  default     = null
}

variable "route_table_ids" {
  description = "List of route table IDs to add routes to"
  type        = list(string)
  default     = []
}

variable "allow_remote_vpc_dns_resolution" {
  description = "Whether to allow DNS resolution from the remote VPC (for accepter type)"
  type        = bool
  default     = true
}

variable "name" {
  description = "Name tag for the peering connection"
  type        = string
  default     = null
}

variable "peer_name" {
  description = "Name tag for the peer network"
  type        = string
  default     = null
}

variable "tags" {
  description = "Map of tags to assign to resources"
  type        = map(string)
  default     = {}
}
