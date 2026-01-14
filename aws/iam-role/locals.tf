locals {
  create_count = var.create ? 1 : 0
  
  # Generate assume role policy from statements if not provided directly
  assume_role_policy_json = var.assume_role_policy != null ? var.assume_role_policy : (
    length(var.assume_role_policy_statements) > 0 ? jsonencode({
      Version = "2012-10-17"
      Statement = [
        for stmt in var.assume_role_policy_statements : {
          Sid       = try(stmt.sid, null)
          Effect    = stmt.effect
          Action    = stmt.actions
          Principal = stmt.principals
          Condition = length(try(stmt.conditions, [])) > 0 ? {
            for cond in stmt.conditions : cond.test => {
              (cond.variable) = cond.values
            }
          } : null
        }
      ]
    }) : null
  )
  
  # Generate inline policy from statements if provided
  inline_policy_from_statements = length(var.policy_statements) > 0 ? jsonencode({
    Version = "2012-10-17"
    Statement = [
      for stmt in var.policy_statements : {
        Sid       = try(stmt.sid, null)
        Effect    = stmt.effect
        Action    = stmt.actions
        Resource  = stmt.resources
        Condition = length(try(stmt.conditions, [])) > 0 ? {
          for cond in stmt.conditions : cond.test => {
            (cond.variable) = cond.values
          }
        } : null
      }
    ]
  }) : null
  
  # Combine inline policies - merge custom inline policies with generated one from statements
  all_inline_policies = local.inline_policy_from_statements != null ? merge(
    var.inline_policies,
    { "inline-policy" = local.inline_policy_from_statements }
  ) : var.inline_policies
}

