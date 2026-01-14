variable "create" {
  description = "Whether to create GuardDuty resources"
  type        = bool
  default     = true
}

variable "enable" {
  description = "Whether to enable GuardDuty detector"
  type        = bool
  default     = true
}

variable "finding_publishing_frequency" {
  description = "Specifies the frequency of notifications sent for finding occurrences"
  type        = string
  default     = "SIX_HOURS"
  validation {
    condition     = contains(["FIFTEEN_MINUTES", "ONE_HOUR", "SIX_HOURS"], var.finding_publishing_frequency)
    error_message = "Finding publishing frequency must be one of: FIFTEEN_MINUTES, ONE_HOUR, SIX_HOURS"
  }
}

variable "datasources" {
  description = "Data sources configuration"
  type = object({
    s3_logs = optional(object({
      enable = bool
    }), { enable = false })
    kubernetes = optional(object({
      audit_logs = object({
        enable = bool
      })
    }), null)
    malware_protection = optional(object({
      scan_ec2_instance_with_findings = object({
        ebs_volumes = object({
          enable = bool
        })
      })
    }), null)
  })
  default = {
    s3_logs = {
      enable = false
    }
  }
}

variable "features" {
  description = "List of GuardDuty features to enable"
  type = list(object({
    name   = string
    status = string
    additional_configuration = optional(list(object({
      name   = string
      status = string
    })), [])
  }))
  default = []
}

variable "tags" {
  description = "Map of tags to assign to resources"
  type        = map(string)
  default     = {}
}
