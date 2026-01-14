variable "create" {
  description = "Whether to create Lambda resources"
  type        = bool
  default     = true
}

variable "function_name" {
  description = "Name of the Lambda function"
  type        = string
}

variable "description" {
  description = "Description of the Lambda function"
  type        = string
  default     = null
}

variable "handler" {
  description = "Function entrypoint in your code"
  type        = string
  default     = null
}

variable "runtime" {
  description = "Lambda runtime"
  type        = string
  default     = null
}

variable "package_type" {
  description = "Lambda deployment package type (Zip or Image)"
  type        = string
  default     = "Zip"
  validation {
    condition     = contains(["Zip", "Image"], var.package_type)
    error_message = "Package type must be either Zip or Image"
  }
}

variable "image_uri" {
  description = "ECR image URI containing the function's deployment package (for Image package type)"
  type        = string
  default     = null
}

variable "filename" {
  description = "Path to the function's deployment package (for Zip package type)"
  type        = string
  default     = null
}

variable "s3_bucket" {
  description = "S3 bucket name containing the function's deployment package"
  type        = string
  default     = null
}

variable "s3_key" {
  description = "S3 key of an object containing the function's deployment package"
  type        = string
  default     = null
}

variable "s3_object_version" {
  description = "Object version containing the function's deployment package"
  type        = string
  default     = null
}

variable "memory_size" {
  description = "Amount of memory in MB your Lambda Function can use at runtime"
  type        = number
  default     = 128
}

variable "timeout" {
  description = "Amount of time your Lambda Function has to run in seconds"
  type        = number
  default     = 3
}

variable "environment_variables" {
  description = "Map of environment variables for the Lambda function"
  type        = map(string)
  default     = {}
}

variable "create_iam_role" {
  description = "Whether to create an IAM role for the Lambda function"
  type        = bool
  default     = true
}

variable "iam_role_name" {
  description = "Name of the IAM role (if creating one)"
  type        = string
  default     = null
}

variable "iam_role_arn" {
  description = "ARN of an existing IAM role to use for the Lambda function"
  type        = string
  default     = null
}

variable "assume_role_policy_statements" {
  description = "IAM assume role policy statements for the Lambda role"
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
  description = "List of managed policy ARNs to attach to the Lambda role"
  type        = list(string)
  default     = []
}

variable "inline_policy_statements" {
  description = "Inline policy statements for the Lambda role"
  type = map(object({
    effect    = string
    actions   = list(string)
    resources = list(string)
    conditions = optional(list(object({
      test     = string
      variable = string
      values   = list(string)
    })), [])
  }))
  default = {}
}

variable "create_function_url" {
  description = "Whether to create a Lambda function URL"
  type        = bool
  default     = false
}

variable "function_url_authorization_type" {
  description = "Type of authentication for the function URL (AWS_IAM or NONE)"
  type        = string
  default     = "NONE"
  validation {
    condition     = contains(["AWS_IAM", "NONE"], var.function_url_authorization_type)
    error_message = "Authorization type must be either AWS_IAM or NONE"
  }
}

variable "function_url_cors" {
  description = "CORS configuration for the function URL"
  type = object({
    allow_credentials = optional(bool)
    allow_headers     = optional(list(string))
    allow_methods     = optional(list(string))
    allow_origins     = optional(list(string))
    expose_headers    = optional(list(string))
    max_age          = optional(number)
  })
  default = null
}

variable "allowed_triggers" {
  description = "Map of allowed triggers for the Lambda function"
  type = map(object({
    principal              = string
    action                 = optional(string, "lambda:InvokeFunction")
    source_arn            = optional(string)
    source_account        = optional(string)
    event_source_token    = optional(string)
    qualifier              = optional(string)
    statement_id           = optional(string)
    statement_id_prefix    = optional(string)
    function_url_auth_type = optional(string)
  }))
  default = {}
}

variable "dead_letter_config" {
  description = "Configuration for dead letter queue"
  type = object({
    target_arn = string
  })
  default = null
}

variable "vpc_config" {
  description = "VPC configuration for the Lambda function"
  type = object({
    subnet_ids         = list(string)
    security_group_ids = list(string)
  })
  default = null
}

variable "tracing_config" {
  description = "Tracing configuration (Active or PassThrough)"
  type = object({
    mode = string
  })
  default = null
}

variable "reserved_concurrent_executions" {
  description = "Amount of reserved concurrent executions for this Lambda function"
  type        = number
  default     = null
}

variable "publish" {
  description = "Whether to publish creation/change as new Lambda Function Version"
  type        = bool
  default     = false
}

variable "cloudwatch_logs_retention_in_days" {
  description = "Specifies the number of days you want to retain log events in the specified log group"
  type        = number
  default     = null
}

variable "tags" {
  description = "Map of tags to assign to resources"
  type        = map(string)
  default     = {}
}
