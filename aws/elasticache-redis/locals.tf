locals {
  create_count = var.create ? 1 : 0
  create_parameter_group = var.create && length(var.parameters) > 0
  parameter_group_family = var.engine == "redis" ? (
    startswith(var.engine_version, "7.") ? "redis7" : (
      startswith(var.engine_version, "6.") ? "redis6.x" : "redis5.0"
    )
  ) : (
    startswith(var.engine_version, "8.") ? "valkey8" : "valkey7"
  )
  security_group_name = var.create_security_group ? (
    var.security_group_name != null ? var.security_group_name : "${var.name}-sg"
  ) : null
}
