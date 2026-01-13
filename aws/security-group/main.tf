# Security Group
resource "aws_security_group" "this" {
  count = local.create_count

  name        = local.security_group_name
  name_prefix = local.security_group_name_prefix
  description = var.description
  vpc_id      = var.vpc_id

  revoke_rules_on_delete = var.revoke_rules_on_delete

  tags = merge(
    var.tags,
    {
      Name = var.name
    }
  )
}

# Ingress rules from predefined rule names with CIDR blocks
resource "aws_security_group_rule" "ingress_rules_with_cidr" {
  for_each = {
    for rule_name in var.ingress_rules : rule_name => local.predefined_rules[rule_name]
    if contains(keys(local.predefined_rules), rule_name) && length(var.ingress_cidr_blocks) > 0
  }

  type              = "ingress"
  from_port         = each.value.from_port
  to_port           = each.value.to_port
  protocol          = each.value.protocol
  description       = each.value.description
  cidr_blocks       = var.ingress_cidr_blocks
  security_group_id = aws_security_group.this[0].id
}

# Ingress rules with custom CIDR blocks
resource "aws_security_group_rule" "ingress_with_custom_cidr_blocks" {
  for_each = {
    for idx, rule in var.ingress_with_cidr_blocks : "custom-${idx}" => rule
  }

  type              = "ingress"
  from_port         = each.value.from_port
  to_port           = each.value.to_port
  protocol          = each.value.protocol
  description       = try(each.value.description, null)
  cidr_blocks       = split(",", each.value.cidr_blocks)
  security_group_id = aws_security_group.this[0].id
}

# Ingress rules with source security group ID
resource "aws_security_group_rule" "ingress_with_source_security_group_id" {
  for_each = {
    for idx, rule in var.ingress_with_source_security_group_id : "sg-${idx}" => {
      rule            = rule
      predefined_rule = try(local.predefined_rules[rule.rule], null)
    }
  }

  type                     = "ingress"
  from_port                = try(each.value.predefined_rule.from_port, each.value.rule.from_port)
  to_port                  = try(each.value.predefined_rule.to_port, each.value.rule.to_port)
  protocol                 = try(each.value.predefined_rule.protocol, each.value.rule.protocol)
  description              = try(each.value.rule.description, try(each.value.predefined_rule.description, null))
  source_security_group_id = each.value.rule.source_security_group_id
  security_group_id        = aws_security_group.this[0].id
}

# Egress rules from predefined rule names with CIDR blocks
resource "aws_security_group_rule" "egress_rules_with_cidr" {
  for_each = {
    for rule_name in var.egress_rules : rule_name => local.predefined_rules[rule_name]
    if contains(keys(local.predefined_rules), rule_name) && length(var.egress_cidr_blocks) > 0
  }

  type              = "egress"
  from_port         = each.value.from_port
  to_port           = each.value.to_port
  protocol          = each.value.protocol
  description       = each.value.description
  cidr_blocks       = var.egress_cidr_blocks
  security_group_id = aws_security_group.this[0].id
}

# Egress rules from predefined rule names (default all-all to 0.0.0.0/0)
resource "aws_security_group_rule" "egress_rules" {
  for_each = {
    for rule_name in var.egress_rules : rule_name => local.predefined_rules[rule_name]
    if contains(keys(local.predefined_rules), rule_name) && length(var.egress_cidr_blocks) == 0
  }

  type              = "egress"
  from_port         = each.value.from_port
  to_port           = each.value.to_port
  protocol          = each.value.protocol
  description       = each.value.description
  cidr_blocks       = ["0.0.0.0/0"]
  security_group_id = aws_security_group.this[0].id
}

# Egress rules with custom CIDR blocks
resource "aws_security_group_rule" "egress_with_custom_cidr_blocks" {
  for_each = {
    for idx, rule in var.egress_with_cidr_blocks : "custom-${idx}" => rule
  }

  type              = "egress"
  from_port         = each.value.from_port
  to_port           = each.value.to_port
  protocol          = each.value.protocol
  description       = try(each.value.description, null)
  cidr_blocks       = split(",", each.value.cidr_blocks)
  security_group_id = aws_security_group.this[0].id
}

# Egress rules with source security group ID
resource "aws_security_group_rule" "egress_with_source_security_group_id" {
  for_each = {
    for idx, rule in var.egress_with_source_security_group_id : "sg-${idx}" => {
      rule            = rule
      predefined_rule = try(local.predefined_rules[rule.rule], null)
    }
  }

  type                     = "egress"
  from_port                = try(each.value.predefined_rule.from_port, each.value.rule.from_port)
  to_port                  = try(each.value.predefined_rule.to_port, each.value.rule.to_port)
  protocol                 = try(each.value.predefined_rule.protocol, each.value.rule.protocol)
  description              = try(each.value.rule.description, try(each.value.predefined_rule.description, null))
  source_security_group_id = each.value.rule.source_security_group_id
  security_group_id        = aws_security_group.this[0].id
}
