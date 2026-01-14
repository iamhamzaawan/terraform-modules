# IAM Role
resource "aws_iam_role" "this" {
  count = local.create_count

  name                 = var.name_prefix != null ? null : var.name
  name_prefix          = var.name_prefix
  description          = var.description
  assume_role_policy   = local.assume_role_policy_json

  tags = var.tags
}

# Attach AWS managed policies
resource "aws_iam_role_policy_attachment" "managed" {
  for_each = local.create_count > 0 ? toset(var.managed_policy_arns) : []

  role       = aws_iam_role.this[0].name
  policy_arn = each.value
}

# Create inline policies
resource "aws_iam_role_policy" "inline" {
  for_each = local.create_count > 0 ? local.all_inline_policies : {}

  name   = each.key
  role   = aws_iam_role.this[0].name
  policy = each.value
}

