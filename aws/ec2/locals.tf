locals {
  create_count = var.create ? 1 : 0
  create_security_group = var.create && var.create_security_group
  create_iam_instance_profile = var.create && var.create_iam_instance_profile
  security_group_name = var.create_security_group ? (
    var.security_group_name != null ? var.security_group_name : "${var.name}-sg"
  ) : null
  iam_role_name = var.create_iam_instance_profile ? (
    var.iam_role_name != null ? var.iam_role_name : "${var.name}-role"
  ) : null
  default_assume_role_policy = var.create_iam_instance_profile ? [
    {
      effect  = "Allow"
      actions = ["sts:AssumeRole"]
      principals = {
        type        = "Service"
        identifiers = ["ec2.amazonaws.com"]
      }
    }
  ] : []
  assume_role_policy_statements = length(var.assume_role_policy_statements) > 0 ? var.assume_role_policy_statements : local.default_assume_role_policy
}
