# KMS Key
resource "aws_kms_key" "this" {
  count = local.create_count

  description             = var.description
  deletion_window_in_days = var.deletion_window_in_days
  enable_key_rotation     = var.enable_key_rotation
  key_usage               = var.key_usage
  customer_master_key_spec = var.customer_master_key_spec

  policy = length(local.key_policy_statements) > 0 ? jsonencode({
    Version   = "2012-10-17"
    Statement = local.key_policy_statements
  }) : null

  tags = merge(
    var.tags,
    {
      Name = var.description
    }
  )
}

# KMS Key Alias
resource "aws_kms_alias" "this" {
  for_each = local.create_count > 0 ? toset(var.aliases) : []

  name          = "alias/${each.value}"
  target_key_id = aws_kms_key.this[0].key_id
}

