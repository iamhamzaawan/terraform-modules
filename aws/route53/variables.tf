variable "create" {
  description = "Whether to create Route53 resources"
  type        = bool
  default     = true
}

variable "zone_name" {
  description = "Name of the hosted zone"
  type        = string
  default     = null
}

variable "zone_id" {
  description = "ID of an existing hosted zone (if not creating one)"
  type        = string
  default     = null
}

variable "zone_comment" {
  description = "Comment for the hosted zone"
  type        = string
  default     = null
}

variable "force_destroy" {
  description = "Whether to force destroy the hosted zone"
  type        = bool
  default     = false
}

variable "private_zone" {
  description = "Whether this is a private hosted zone"
  type        = bool
  default     = false
}

variable "vpc_id" {
  description = "VPC ID for private hosted zone"
  type        = string
  default     = null
}

variable "vpc_region" {
  description = "Region of the VPC for private hosted zone"
  type        = string
  default     = null
}

variable "records" {
  description = "Map of Route53 records to create"
  type = map(object({
    name    = string
    type    = string
    ttl     = optional(number)
    records = optional(list(string))
    set_identifier = optional(string)
    weighted_routing_policy = optional(object({
      weight = number
    }))
    geolocation_routing_policy = optional(object({
      continent   = optional(string)
      country     = optional(string)
      subdivision = optional(string)
    }))
    latency_routing_policy = optional(object({
      region = string
    }))
    failover_routing_policy = optional(object({
      type = string
    }))
    multivalue_answer_routing_policy = optional(bool)
    alias = optional(object({
      name                   = string
      zone_id                = string
      evaluate_target_health = optional(bool, false)
    }))
    allow_overwrite = optional(bool, false)
    health_check_id = optional(string)
  }))
  default = {}
}

variable "tags" {
  description = "Map of tags to assign to resources"
  type        = map(string)
  default     = {}
}
