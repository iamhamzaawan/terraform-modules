locals {
  create_count = var.create ? 1 : 0
  create_s3_bucket = var.create && var.s3_bucket_name != null && var.s3_bucket_arn == null
  use_existing_s3_bucket = var.create && var.s3_bucket_arn != null
  s3_bucket_id = local.create_s3_bucket ? module.s3_bucket[0].s3_bucket_id : (local.use_existing_s3_bucket ? split("/", var.s3_bucket_arn)[length(split("/", var.s3_bucket_arn)) - 1] : null)
  s3_bucket_arn_value = local.create_s3_bucket ? module.s3_bucket[0].s3_bucket_arn : (local.use_existing_s3_bucket ? var.s3_bucket_arn : null)
  cloud_watch_logs_group_name = var.cloud_watch_logs_group_name != null ? var.cloud_watch_logs_group_name : "CloudTrail/${var.name}"
  create_cloudwatch_logs_role = var.create && var.create_cloudwatch_logs_role && var.cloud_watch_logs_role_arn == null
}
