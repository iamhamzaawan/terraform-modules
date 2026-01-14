locals {
  create_count = var.create ? 1 : 0
  db_instance_id = var.create ? aws_db_instance.this[0].id : null
  final_snapshot_id = var.skip_final_snapshot ? null : (
    var.final_snapshot_identifier != null ? var.final_snapshot_identifier : "${var.identifier}-final-snapshot"
  )
  security_group_ids = var.create_security_group ? concat(var.vpc_security_group_ids, [module.security_group[0].security_group_id]) : var.vpc_security_group_ids
  
  # Parameter group name (only if created, otherwise null to use default)
  parameter_group_name = local.create_count > 0 && length(var.parameters) > 0 ? aws_db_parameter_group.this[0].name : null
  
  create_replicas = local.create_count > 0 && length(var.replicas) > 0
}

