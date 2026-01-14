# Random password for master user
resource "random_password" "master_password" {
  count   = local.create_count > 0 && var.create_random_password ? 1 : 0
  length  = 20
  special = true
}

# DB Parameter Group (only create if parameters are provided)
resource "aws_db_parameter_group" "this" {
  count = local.create_count > 0 && length(var.parameters) > 0 ? 1 : 0

  name   = "${var.identifier}-params"
  family = var.family

  dynamic "parameter" {
    for_each = var.parameters
    content {
      name         = parameter.value.name
      value        = parameter.value.value
      apply_method = try(parameter.value.apply_method, "immediate")
    }
  }

  tags = var.tags
}

# DB Option Group (for engines that support it)
resource "aws_db_option_group" "this" {
  count = local.create_count > 0 && length(var.options) > 0 ? 1 : 0

  name                     = "${var.identifier}-options"
  option_group_description = "Option group for ${var.identifier}"
  engine_name              = var.engine
  major_engine_version     = var.major_engine_version

  dynamic "option" {
    for_each = var.options
    content {
      option_name = option.value.option_name

      dynamic "option_settings" {
        for_each = try(option.value.option_settings, [])
        content {
          name  = option_settings.value.name
          value = option_settings.value.value
        }
      }
    }
  }

  tags = var.tags
}

# Security Group
module "security_group" {
  source = "../security-group"
  count  = local.create_count > 0 && var.create_security_group ? 1 : 0

  name        = "${var.identifier}-sg"
  description = "Security group for RDS instance ${var.identifier}"
  vpc_id      = var.vpc_id

  # Ingress rules
  ingress_rules       = var.security_group_ingress_rules
  ingress_cidr_blocks = var.security_group_ingress_cidr_blocks
  ingress_with_cidr_blocks = var.security_group_ingress_with_cidr_blocks
  ingress_with_source_security_group_id = var.security_group_ingress_with_source_security_group_id

  # Default egress rule to allow all outbound traffic
  egress_rules = ["all-all"]

  tags = merge(
    var.tags,
    {
      Name = "${var.identifier}-sg"
    }
  )
}

# Replica Security Group (created automatically when replicas exist)
module "replica_security_group" {
  source = "../security-group"
  count  = local.create_replicas ? 1 : 0

  name        = "${var.identifier}-replica-sg"
  description = "Security group for RDS replica instances of ${var.identifier}"
  vpc_id      = var.vpc_id

  # Ingress rules for replicas (can be different from primary)
  ingress_rules       = var.replica_security_group_ingress_rules
  ingress_cidr_blocks = var.replica_security_group_ingress_cidr_blocks
  ingress_with_cidr_blocks = var.replica_security_group_ingress_with_cidr_blocks
  ingress_with_source_security_group_id = var.replica_security_group_ingress_with_source_security_group_id

  # Default egress rule to allow all outbound traffic
  egress_rules = ["all-all"]

  tags = merge(
    var.tags,
    {
      Name = "${var.identifier}-replica-sg"
    }
  )
}

# CloudWatch Log Groups
module "cloudwatch_log_group" {
  source = "../cloudwatch-log-group"
  for_each = local.create_count > 0 && var.create_cloudwatch_log_group ? toset(var.enabled_cloudwatch_logs_exports) : []

  name              = "/aws/rds/instance/${var.identifier}/${each.value}"
  retention_in_days = 7

  tags = var.tags
}

# IAM Role for Enhanced Monitoring
resource "aws_iam_role" "monitoring" {
  count = local.create_count > 0 && var.create_monitoring_role ? 1 : 0

  name = var.monitoring_role_name != null ? var.monitoring_role_name : "${var.identifier}-monitoring"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "monitoring.rds.amazonaws.com"
        }
      }
    ]
  })

  tags = var.tags
}

resource "aws_iam_role_policy_attachment" "monitoring" {
  count = local.create_count > 0 && var.create_monitoring_role ? 1 : 0

  role       = aws_iam_role.monitoring[0].name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AmazonRDSEnhancedMonitoringRole"
}

# RDS Instance (Primary)
resource "aws_db_instance" "this" {
  count = local.create_count

  identifier     = var.identifier
  engine         = var.engine
  engine_version = var.engine_version
  instance_class = var.instance_class

  allocated_storage     = var.allocated_storage
  max_allocated_storage  = var.max_allocated_storage
  storage_type          = var.storage_type
  storage_encrypted      = var.storage_encrypted
  kms_key_id            = var.kms_key_id

  db_name  = var.db_name
  username = var.username
  password = var.create_random_password ? random_password.master_password[0].result : var.password
  port     = var.port

  db_subnet_group_name   = var.db_subnet_group_name
  vpc_security_group_ids = local.security_group_ids

  multi_az = var.multi_az

  allow_major_version_upgrade = var.allow_major_version_upgrade
  auto_minor_version_upgrade  = var.auto_minor_version_upgrade
  apply_immediately           = var.apply_immediately

  maintenance_window         = var.maintenance_window
  backup_window              = var.backup_window
  backup_retention_period    = var.backup_retention_period
  skip_final_snapshot        = var.skip_final_snapshot
  final_snapshot_identifier  = local.final_snapshot_id
  deletion_protection        = var.deletion_protection

  enabled_cloudwatch_logs_exports = var.enabled_cloudwatch_logs_exports
  create_cloudwatch_log_group     = false      # We create it separately

  performance_insights_enabled          = var.performance_insights_enabled
  performance_insights_retention_period = var.performance_insights_enabled ? var.performance_insights_retention_period : null

  monitoring_interval = var.monitoring_interval
  monitoring_role_arn = var.create_monitoring_role ? aws_iam_role.monitoring[0].arn : null

  parameter_group_name = local.parameter_group_name
  option_group_name    = length(var.options) > 0 ? aws_db_option_group.this[0].name : null

  ca_cert_identifier = var.ca_cert_identifier

  tags        = var.tags
  db_instance_tags = var.db_instance_tags
}

# Replica Instances (created from primary)
resource "aws_db_instance" "replica" {
  for_each = local.create_replicas ? var.replicas : {}

  identifier         = "${var.identifier}-${try(each.value.identifier_suffix, each.key)}"
  replicate_source_db = aws_db_instance.this[0].id
  engine              = var.engine
  engine_version      = var.engine_version
  instance_class      = try(each.value.instance_class, var.instance_class)

  allocated_storage     = try(each.value.allocated_storage, var.allocated_storage)
  max_allocated_storage  = try(each.value.max_allocated_storage, var.max_allocated_storage)
  storage_type          = var.storage_type
  storage_encrypted      = var.storage_encrypted
  kms_key_id            = var.kms_key_id

  # Replicas inherit db_name, username, password, and port from source
  port = var.port

  db_subnet_group_name   = var.db_subnet_group_name
  vpc_security_group_ids = local.create_replicas ? concat(var.vpc_security_group_ids, [module.replica_security_group[0].security_group_id]) : local.security_group_ids

  multi_az = try(each.value.multi_az, false)

  allow_major_version_upgrade = var.allow_major_version_upgrade
  auto_minor_version_upgrade  = try(each.value.auto_minor_version_upgrade, var.auto_minor_version_upgrade)
  apply_immediately           = var.apply_immediately

  maintenance_window         = var.maintenance_window
  backup_window              = var.backup_window
  backup_retention_period    = var.backup_retention_period
  skip_final_snapshot        = true  # Replicas typically skip final snapshot
  deletion_protection        = false # Replicas typically don't have deletion protection

  enabled_cloudwatch_logs_exports = var.enabled_cloudwatch_logs_exports
  create_cloudwatch_log_group     = false

  performance_insights_enabled          = var.performance_insights_enabled
  performance_insights_retention_period = var.performance_insights_enabled ? var.performance_insights_retention_period : null

  monitoring_interval = var.monitoring_interval
  monitoring_role_arn = var.create_monitoring_role ? aws_iam_role.monitoring[0].arn : null

  # Replicas can have their own parameter group or use the primary's (or default if none)
  parameter_group_name = try(each.value.create_db_parameter_group, false) && length(try(each.value.parameters, [])) > 0 ? aws_db_parameter_group.replica[each.key].name : local.parameter_group_name
  option_group_name    = length(var.options) > 0 ? aws_db_option_group.this[0].name : null

  ca_cert_identifier = var.ca_cert_identifier

  tags = merge(
    var.tags,
    {
      ReplicaOf = var.identifier
    }
  )
}

# Parameter Groups for Replicas (if needed)
resource "aws_db_parameter_group" "replica" {
  for_each = local.create_replicas ? {
    for k, v in var.replicas : k => v
    if try(v.create_db_parameter_group, false) && length(try(v.parameters, [])) > 0
  } : {}

  name   = "${var.identifier}-${try(each.value.identifier_suffix, each.key)}-params"
  family = var.family

  dynamic "parameter" {
    for_each = try(each.value.parameters, [])
    content {
      name         = parameter.value.name
      value        = parameter.value.value
      apply_method = try(parameter.value.apply_method, "immediate")
    }
  }

  tags = merge(
    var.tags,
    {
      ReplicaOf = var.identifier
    }
  )
}

