variable "create" {
  description = "Whether to create instance scheduler"
  type        = bool
  default     = true
}

variable "schedule_group_name" {
  description = "Name of the EventBridge Scheduler group"
  type        = string
  default     = "Instance_Scheduler"
}

variable "instance_ids" {
  description = "List of EC2 instance IDs to schedule"
  type        = list(string)
}

variable "start_schedule" {
  description = "Schedule expression for starting instances (cron or rate)"
  type        = string
  default     = "cron(0 8 ? * MON-FRI *)"
}

variable "stop_schedule" {
  description = "Schedule expression for stopping instances (cron or rate)"
  type        = string
  default     = "cron(0 18 ? * MON-FRI *)"
}

variable "timezone" {
  description = "Timezone for schedule expressions (e.g., Europe/Sarajevo, America/New_York)"
  type        = string
  default     = "UTC"
}

variable "flexible_time_window_mode" {
  description = "Flexible time window mode (OFF, FLEXIBLE)"
  type        = string
  default     = "OFF"
  validation {
    condition     = contains(["OFF", "FLEXIBLE"], var.flexible_time_window_mode)
    error_message = "Flexible time window mode must be either OFF or FLEXIBLE"
  }
}

variable "flexible_time_window_maximum_window_in_minutes" {
  description = "Maximum window in minutes for flexible time window (only used if mode is FLEXIBLE)"
  type        = number
  default     = null
}

variable "tag_instances" {
  description = "Whether to tag instances with power_scheduled tag"
  type        = bool
  default     = true
}

variable "power_scheduled_tag_key" {
  description = "Tag key to use for power scheduled tag"
  type        = string
  default     = "power_scheduled"
}

variable "power_scheduled_tag_value" {
  description = "Tag value to use for power scheduled tag"
  type        = string
  default     = "True"
}

variable "tags" {
  description = "Map of tags to assign to resources"
  type        = map(string)
  default     = {}
}
