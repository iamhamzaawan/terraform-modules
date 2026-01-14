# Data source for existing cluster (if cluster_id is provided)
data "aws_rds_cluster" "existing" {
  count = var.cluster_id != null ? 1 : 0
  cluster_identifier = var.cluster_id
}

# CloudWatch Log Groups
module "cloudwatch_log_group" {
  source = "../cloudwatch-log-group"
  for_each = local.create_count > 0 && var.create_cloudwatch_log_group ? toset(var.enabled_cloudwatch_logs_exports) : []

  name              = "/aws/rds/cluster/${var.name}/${each.value}"
  retention_in_days = 7

  tags = var.tags
}

# IAM Role for Enhanced Monitoring
resource "aws_iam_role" "monitoring" {
  count = local.create_count > 0 && var.create_monitoring_role ? 1 : 0

  name = var.monitoring_role_name != null ? var.monitoring_role_name : "${var.name}-monitoring"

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

# Security Group
module "security_group" {
  source = "../security-group"  # Will change later to full path with tag
  count  = local.create_count > 0 && var.create_security_group ? 1 : 0

  name        = "${var.name}-sg"
  description = "Security group for Aurora cluster ${var.name}"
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
      Name = "${var.name}-sg"
    }
  )
}

# Aurora Cluster
resource "aws_rds_cluster" "this" {
  count = local.create_count

  cluster_identifier = var.name
  engine              = var.engine
  engine_version       = var.engine_version

  database_name   = var.database_name
  master_username = var.master_username
  master_password = var.manage_master_user_password ? null : var.master_password
  manage_master_user_password = var.manage_master_user_password
  port            = var.port

  db_subnet_group_name   = var.db_subnet_group_name
  vpc_security_group_ids = local.security_group_ids

  storage_encrypted = var.storage_encrypted
  kms_key_id        = var.kms_key_id

  backup_retention_period   = var.backup_retention_period
  preferred_backup_window   = var.preferred_backup_window
  preferred_maintenance_window = var.preferred_maintenance_window

  enabled_cloudwatch_logs_exports = var.enabled_cloudwatch_logs_exports

  performance_insights_enabled          = var.performance_insights_enabled
  performance_insights_retention_period = var.performance_insights_enabled ? var.performance_insights_retention_period : null

  monitoring_interval = var.monitoring_interval
  monitoring_role_arn = var.create_monitoring_role ? aws_iam_role.monitoring[0].arn : null

  deletion_protection       = var.deletion_protection
  skip_final_snapshot       = var.skip_final_snapshot
  final_snapshot_identifier = local.final_snapshot_id

  db_cluster_parameter_group_name = var.db_cluster_parameter_group_name

  serverlessv2_scaling_configuration = var.serverlessv2_scaling_configuration != null ? [
    {
      max_capacity = var.serverlessv2_scaling_configuration.max_capacity
      min_capacity = var.serverlessv2_scaling_configuration.min_capacity
    }
  ] : []

  tags = var.tags
}

# Aurora Instances
resource "aws_rds_cluster_instance" "this" {
  for_each = local.create_instances ? var.instances : {}

  identifier         = try(each.value.identifier, "${var.name}-${each.key}")
  cluster_identifier = local.cluster_id
  instance_class      = try(each.value.instance_class, var.instance_class)
  engine              = var.engine
  engine_version      = var.engine_version

  auto_minor_version_upgrade = try(each.value.auto_minor_version_upgrade, var.auto_minor_version_upgrade)
  promotion_tier             = try(each.value.promotion_tier, null)

  performance_insights_enabled          = var.performance_insights_enabled
  performance_insights_retention_period = var.performance_insights_enabled ? var.performance_insights_retention_period : null

  monitoring_interval = var.monitoring_interval
  monitoring_role_arn = var.create_monitoring_role ? aws_iam_role.monitoring[0].arn : null

  db_parameter_group_name = var.db_parameter_group_name

  tags = var.tags
}

