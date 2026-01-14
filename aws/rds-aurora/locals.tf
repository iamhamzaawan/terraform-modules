locals {
  create_count = var.create && var.cluster_id == null ? 1 : 0
  cluster_id = var.cluster_id != null ? var.cluster_id : (var.create ? aws_rds_cluster.this[0].id : null)
  final_snapshot_id = var.skip_final_snapshot ? null : (
    var.final_snapshot_identifier != null ? var.final_snapshot_identifier : "${var.name}-final-snapshot"
  )
  security_group_ids = var.create_security_group ? concat(var.vpc_security_group_ids, [module.security_group[0].security_group_id]) : var.vpc_security_group_ids
  
  create_instances = local.cluster_id != null && length(var.instances) > 0
}

