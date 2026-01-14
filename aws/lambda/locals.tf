locals {
  create_count = var.create ? 1 : 0
  create_role  = var.create && var.create_iam_role
  iam_role_name = var.create_iam_role ? (
    var.iam_role_name != null ? var.iam_role_name : "${var.function_name}-role"
  ) : null
  default_assume_role_policy = var.create_iam_role ? [
    {
      effect  = "Allow"
      actions = ["sts:AssumeRole"]
      principals = {
        type        = "Service"
        identifiers = ["lambda.amazonaws.com"]
      }
    }
  ] : []
  assume_role_policy_statements = length(var.assume_role_policy_statements) > 0 ? var.assume_role_policy_statements : local.default_assume_role_policy
}
