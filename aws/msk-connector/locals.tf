locals {
  create_count = var.create ? 1 : 0
  create_cloudwatch_log_group = var.create && var.create_cloudwatch_log_group
  cloudwatch_log_group_name = "/aws/mskconnect/${var.name}"
  
  kafka_topic_arn_prefix = "arn:aws:kafka:${data.aws_region.current.name}:${data.aws_caller_identity.current.account_id}:topic/${data.aws_msk_cluster.cluster.cluster_name}"
  kafka_group_arn_prefix = "arn:aws:kafka:${data.aws_region.current.name}:${data.aws_caller_identity.current.account_id}:group/${data.aws_msk_cluster.cluster.cluster_name}"
}
