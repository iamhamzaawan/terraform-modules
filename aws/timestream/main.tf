# Security Group
module "security_group" {
  source = "../security-group"
  count  = local.create_security_group ? 1 : 0

  name        = local.security_group_name
  description = var.security_group_description
  vpc_id      = var.vpc_id

  ingress_rules_with_cidr = length(var.allowed_cidr_blocks) > 0 ? [
    for cidr in var.allowed_cidr_blocks : {
      from_port   = var.port
      to_port     = var.port
      protocol    = "tcp"
      cidr_blocks  = [cidr]
      description = "Allow Timestream access from ${cidr}"
    }
  ] : []

  ingress_rules_with_source_security_group_id = length(var.allowed_security_group_ids) > 0 ? [
    for sg_id in var.allowed_security_group_ids : {
      from_port                = var.port
      to_port                  = var.port
      protocol                 = "tcp"
      source_security_group_id = sg_id
      description              = "Allow Timestream access from security group"
    }
  ] : []

  egress_rules = ["all-all"]

  tags = var.tags
}

# Timestream InfluxDB Instance
resource "aws_timestreaminfluxdb_db_instance" "this" {
  count = local.create_count

  name                   = var.name
  db_instance_type       = var.db_instance_type
  allocated_storage      = var.allocated_storage
  deployment_type        = var.deployment_type
  db_storage_type        = var.db_storage_type
  bucket                 = var.bucket
  organization           = var.organization
  username               = var.username
  password               = var.password
  publicly_accessible    = var.publicly_accessible
  vpc_security_group_ids = local.create_security_group ? [module.security_group[0].security_group_id] : var.vpc_security_group_ids
  vpc_subnet_ids         = var.vpc_subnet_ids

  tags = var.tags
}
