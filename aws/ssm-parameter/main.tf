# SSM Parameter
resource "aws_ssm_parameter" "this" {
  count = local.create_count

  name        = var.name
  description = var.description
  type        = var.type
  value       = var.value
  tier        = var.tier
  key_id      = var.type == "SecureString" ? var.key_id : null

  tags = var.tags
}

