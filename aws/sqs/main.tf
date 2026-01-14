# Dead Letter Queue
resource "aws_sqs_queue" "dlq" {
  count = local.create_count > 0 && var.create_dlq ? 1 : 0

  name                        = local.dlq_name
  fifo_queue                  = var.fifo_queue
  content_based_deduplication = var.fifo_queue ? var.content_based_deduplication : null
  deduplication_scope         = var.fifo_queue ? var.deduplication_scope : null
  fifo_throughput_limit       = var.fifo_queue ? var.fifo_throughput_limit : null

  message_retention_seconds = var.message_retention_seconds
  max_message_size          = var.max_message_size
  receive_wait_time_seconds = var.receive_wait_time_seconds
  delay_seconds             = var.delay_seconds

  kms_master_key_id                 = var.kms_master_key_id
  kms_data_key_reuse_period_seconds = var.kms_data_key_reuse_period_seconds

  tags = merge(
    var.tags,
    {
      Name = local.dlq_name
      Type = "DLQ"
    }
  )
}

# Main Queue
resource "aws_sqs_queue" "this" {
  count = local.create_count

  name                        = local.queue_name
  fifo_queue                  = var.fifo_queue
  content_based_deduplication = var.fifo_queue ? var.content_based_deduplication : null
  deduplication_scope         = var.fifo_queue ? var.deduplication_scope : null
  fifo_throughput_limit       = var.fifo_queue ? var.fifo_throughput_limit : null

  visibility_timeout_seconds  = var.visibility_timeout_seconds
  message_retention_seconds   = var.message_retention_seconds
  max_receive_count           = var.create_dlq ? var.max_receive_count : null
  receive_wait_time_seconds  = var.receive_wait_time_seconds
  delay_seconds              = var.delay_seconds
  max_message_size           = var.max_message_size

  kms_master_key_id                 = var.kms_master_key_id
  kms_data_key_reuse_period_seconds = var.kms_data_key_reuse_period_seconds

  redrive_policy = var.create_dlq ? jsonencode({
    deadLetterTargetArn = aws_sqs_queue.dlq[0].arn
    maxReceiveCount     = var.max_receive_count
  }) : var.redrive_policy

  redrive_allow_policy = var.redrive_allow_policy

  tags = merge(
    var.tags,
    {
      Name = local.queue_name
    }
  )
}

# Queue Policy
resource "aws_sqs_queue_policy" "this" {
  count = local.create_count > 0 && var.create_queue_policy ? 1 : 0

  queue_url = aws_sqs_queue.this[0].id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      for k, v in var.queue_policy_statements : {
        Sid    = lookup(v, "sid", k)
        Effect = v.effect
        Action = v.actions
        Principal = length(lookup(v, "principals", [])) > 0 ? {
          for p in v.principals : p.type => p.identifiers
        } : "*"
        Resource = length(lookup(v, "resources", [])) > 0 ? v.resources : aws_sqs_queue.this[0].arn
        Condition = length(lookup(v, "conditions", [])) > 0 ? {
          for c in v.conditions : c.test => {
            (c.variable) = c.values
          }
        } : null
      }
    ]
  })
}
