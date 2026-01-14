locals {
  create_count = var.create ? 1 : 0
  create_security_group = var.create && var.create_security_group
  security_group_name = var.create_security_group ? (
    var.security_group_name != null ? var.security_group_name : "${var.name}-sg"
  ) : null
}
