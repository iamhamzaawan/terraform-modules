# Subnet Group
resource "aws_elasticache_subnet_group" "this" {
  count = local.create_count

  name       = "${var.name}-subnet-group"
  subnet_ids = var.subnet_ids

  tags = var.tags
}

# Parameter Group
resource "aws_elasticache_parameter_group" "this" {
  count = local.create_parameter_group ? 1 : 0

  name   = "${var.name}-params"
  family = local.parameter_group_family

  dynamic "parameter" {
    for_each = var.parameters
    content {
      name  = parameter.value.name
      value = parameter.value.value
    }
  }

  tags = var.tags
}

# Security Group
module "security_group" {
  source = "../security-group"
  count  = local.create_count > 0 && var.create_security_group ? 1 : 0

  name        = local.security_group_name
  description = var.security_group_description
  vpc_id      = var.vpc_id

  ingress_rules_with_cidr = length(var.allowed_cidr_blocks) > 0 ? [
    for cidr in var.allowed_cidr_blocks : {
      from_port   = var.port
      to_port     = var.port
      protocol    = "tcp"
      cidr_blocks  = [cidr]
      description = "Allow Redis access from ${cidr}"
    }
  ] : []

  ingress_rules_with_source_security_group_id = length(var.allowed_security_group_ids) > 0 ? [
    for sg_id in var.allowed_security_group_ids : {
      from_port                = var.port
      to_port                  = var.port
      protocol                 = "tcp"
      source_security_group_id = sg_id
      description              = "Allow Redis access from security group"
    }
  ] : []

  egress_rules = ["all-all"]

  tags = var.tags
}

# Replication Group
resource "aws_elasticache_replication_group" "this" {
  count = local.create_count

  replication_group_id       = var.name
  description                = var.description != null ? var.description : "ElastiCache Redis replication group"
  engine                     = var.engine
  engine_version             = var.engine_version
  node_type                  = var.node_type
  port                       = var.port
  parameter_group_name       = local.create_parameter_group ? aws_elasticache_parameter_group.this[0].name : var.parameter_group_name
  subnet_group_name          = aws_elasticache_subnet_group.this[0].name
  security_group_ids         = var.create_security_group ? [module.security_group[0].security_group_id] : []
  at_rest_encryption_enabled  = var.at_rest_encryption_enabled
  transit_encryption_enabled  = var.transit_encryption_enabled
  auth_token                 = var.auth_token
  automatic_failover_enabled = var.automatic_failover_enabled
  multi_az_enabled           = var.multi_az_enabled
  num_node_groups            = var.num_node_groups
  replicas_per_node_group    = var.replicas_per_node_group
  snapshot_retention_limit   = var.snapshot_retention_limit
  snapshot_window            = var.snapshot_window
  maintenance_window         = var.maintenance_window
  notification_topic_arn     = var.notification_topic_arn

  dynamic "log_delivery_configuration" {
    for_each = var.log_delivery_configuration
    content {
      destination      = log_delivery_configuration.value.destination
      destination_type = log_delivery_configuration.value.destination_type
      log_format       = log_delivery_configuration.value.log_format
      log_type         = log_delivery_configuration.value.log_type
    }
  }

  tags = var.tags
}
