# SNS Topic
resource "aws_sns_topic" "this" {
  count = local.create_count

  name                        = local.topic_name
  display_name                = var.display_name
  fifo_topic                  = var.fifo_topic
  content_based_deduplication = var.fifo_topic ? var.content_based_deduplication : null
  kms_master_key_id           = var.kms_master_key_id
  delivery_policy              = var.delivery_policy
  policy                       = var.policy

  tags = var.tags
}

