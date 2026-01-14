locals {
  create_count = var.create ? 1 : 0
  create_cloudwatch_log_group = var.create && var.create_cloudwatch_log_group && var.logging_info != null && lookup(var.logging_info, "broker_logs", null) != null && lookup(var.logging_info.broker_logs, "cloudwatch_logs", null) != null && var.logging_info.broker_logs.cloudwatch_logs.enabled && lookup(var.logging_info.broker_logs.cloudwatch_logs, "log_group", null) == null
  cloudwatch_log_group_name = var.cloudwatch_log_group_name != null ? var.cloudwatch_log_group_name : "/aws/msk/${var.cluster_name}"
}
