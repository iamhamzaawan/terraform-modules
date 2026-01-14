data "aws_caller_identity" "current" {}
data "aws_region" "current" {}

# S3 Bucket for CloudTrail
module "s3_bucket" {
  source = "../s3"
  count  = local.create_s3_bucket ? 1 : 0

  bucket = var.s3_bucket_name

  logging = var.s3_bucket_logging_target_bucket != null ? {
    target_bucket = var.s3_bucket_logging_target_bucket
    target_prefix = var.s3_bucket_logging_target_prefix != null ? var.s3_bucket_logging_target_prefix : "s3/${var.s3_bucket_name}/"
  } : null

  bucket_policy_statements = [
    {
      sid    = "AWSCloudTrailAclCheck"
      effect = "Allow"
      principals = {
        type        = "Service"
        identifiers = ["cloudtrail.amazonaws.com"]
      }
      actions   = ["s3:GetBucketAcl"]
      resources = ["${local.s3_bucket_arn_value}"]
    },
    {
      sid    = "AWSCloudTrailWrite"
      effect = "Allow"
      principals = {
        type = "Service"
        identifiers = [
          "cloudtrail.amazonaws.com",
          "config.amazonaws.com"
        ]
      }
      actions   = ["s3:PutObject"]
      resources = ["${local.s3_bucket_arn_value}/*"]
      conditions = [
        {
          test     = "StringEquals"
          variable = "s3:x-amz-acl"
          values   = ["bucket-owner-full-control"]
        }
      ]
    }
  ]

  tags = var.tags
}

# CloudWatch Log Group
module "cloudwatch_log_group" {
  source = "../cloudwatch-log-group"
  count  = local.create_count > 0 && var.cloud_watch_logs_role_arn != null || local.create_cloudwatch_logs_role ? 1 : 0

  name              = local.cloud_watch_logs_group_name
  retention_in_days = 731 # 2 years default

  tags = var.tags
}

# IAM Role for CloudWatch Logs
module "cloudwatch_logs_role" {
  source = "../iam-role"
  count  = local.create_cloudwatch_logs_role ? 1 : 0

  name = "${var.name}-cloudwatch-logs"

  assume_role_policy_statements = [
    {
      effect  = "Allow"
      actions = ["sts:AssumeRole"]
      principals = {
        type        = "Service"
        identifiers = ["cloudtrail.amazonaws.com"]
      }
      conditions = [
        {
          test     = "StringEquals"
          variable = "aws:SourceAccount"
          values   = [data.aws_caller_identity.current.account_id]
        }
      ]
    }
  ]

  inline_policy_statements = {
    WriteCloudWatchLogs = {
      effect    = "Allow"
      actions = [
        "logs:CreateLogStream",
        "logs:PutLogEvents",
      ]
      resources = ["${module.cloudwatch_log_group[0].log_group_arn}:*"]
    }
  }

  tags = var.tags
}

# CloudTrail
resource "aws_cloudtrail" "this" {
  count = local.create_count

  name                          = var.name
  s3_bucket_name                = local.s3_bucket_id
  s3_key_prefix                 = var.s3_key_prefix
  enable_logging                = var.enable_logging
  include_global_service_events = var.include_global_service_events
  is_multi_region_trail          = var.is_multi_region_trail
  enable_log_file_validation    = var.enable_log_file_validation
  cloud_watch_logs_group_arn    = local.create_cloudwatch_logs_role ? "${module.cloudwatch_log_group[0].log_group_arn}:*" : (var.cloud_watch_logs_role_arn != null ? "${module.cloudwatch_log_group[0].log_group_arn}:*" : null)
  cloud_watch_logs_role_arn     = local.create_cloudwatch_logs_role ? module.cloudwatch_logs_role[0].role_arn : var.cloud_watch_logs_role_arn
  kms_key_id                     = var.kms_key_id

  dynamic "event_selector" {
    for_each = var.event_selector
    content {
      read_write_type                 = lookup(event_selector.value, "read_write_type", null)
      include_management_events       = lookup(event_selector.value, "include_management_events", true)
      exclude_management_event_sources = lookup(event_selector.value, "exclude_management_event_sources", [])

      dynamic "data_resource" {
        for_each = lookup(event_selector.value, "data_resource", [])
        content {
          type   = data_resource.value.type
          values = data_resource.value.values
        }
      }
    }
  }

  dynamic "insight_selector" {
    for_each = var.insight_selector
    content {
      insight_type = insight_selector.value
    }
  }

  tags = var.tags

  depends_on = [
    module.s3_bucket
  ]
}
