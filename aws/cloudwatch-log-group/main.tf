locals {
  create_count = var.create ? 1 : 0
}

# CloudWatch Log Group
resource "aws_cloudwatch_log_group" "this" {
  count = local.create_count

  name              = var.name
  retention_in_days = var.retention_in_days
  kms_key_id       = var.kms_key_id

  tags = merge(
    var.tags,
    {
      Name = var.name
    }
  )
}

