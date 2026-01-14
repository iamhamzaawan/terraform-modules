# Secrets Manager Secrets
resource "aws_secretsmanager_secret" "this" {
  for_each = var.create ? var.secrets : {}

  name                    = each.value.name
  description             = lookup(each.value, "description", null)
  recovery_window_in_days = lookup(each.value, "recovery_window_in_days", 30)
  kms_key_id              = lookup(each.value, "kms_key_id", null)
  policy                  = lookup(each.value, "policy", null)

  tags = merge(
    var.tags,
    lookup(each.value, "tags", {})
  )
}

# Secret Versions
resource "aws_secretsmanager_secret_version" "this" {
  for_each = var.create ? {
    for k, v in var.secrets : k => v
    if lookup(v, "value", null) != null || lookup(v, "secret_binary", null) != null
  } : {}

  secret_id     = aws_secretsmanager_secret.this[each.key].id
  secret_string = lookup(each.value, "value", null)
  secret_binary = lookup(each.value, "secret_binary", null)
}

# Rotation Configuration
resource "aws_secretsmanager_secret_rotation" "this" {
  for_each = var.create ? {
    for k, v in var.secrets : k => v
    if lookup(v, "rotation_enabled", false) && lookup(v, "rotation_lambda_arn", null) != null
  } : {}

  secret_id           = aws_secretsmanager_secret.this[each.key].id
  rotation_lambda_arn = each.value.rotation_lambda_arn

  dynamic "rotation_rules" {
    for_each = lookup(each.value, "rotation_rules", null) != null ? [each.value.rotation_rules] : []
    content {
      automatically_after_days = rotation_rules.value.automatically_after_days
      duration                 = lookup(rotation_rules.value, "duration", null)
      schedule_expression      = lookup(rotation_rules.value, "schedule_expression", null)
    }
  }
}
