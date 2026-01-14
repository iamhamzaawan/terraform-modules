variable "create" {
  description = "Whether to create the ACM certificate"
  type        = bool
  default     = true
}

variable "domain_name" {
  description = "Certificate domain name"
  type        = string
}

variable "subject_alternative_names" {
  description = "List of subject alternative names (SANs)"
  type        = list(string)
  default     = []
}

variable "validation_method" {
  description = "Validation method (DNS or EMAIL)"
  type        = string
  default     = "DNS"
  validation {
    condition     = contains(["DNS", "EMAIL"], var.validation_method)
    error_message = "Validation method must be either DNS or EMAIL"
  }
}

variable "create_validation_records" {
  description = "Whether to create Route53 validation records"
  type        = bool
  default     = true
}

variable "zone_id" {
  description = "Route53 zone ID for DNS validation records"
  type        = string
  default     = null
}

variable "validation_record_ttl" {
  description = "TTL for validation records"
  type        = number
  default     = 60
}

variable "tags" {
  description = "Map of tags to assign to resources"
  type        = map(string)
  default     = {}
}
