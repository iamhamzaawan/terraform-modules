# Backup Vault
resource "aws_backup_vault" "this" {
  count = local.create_count

  name        = var.vault_name
  kms_key_arn = var.vault_kms_key_arn

  tags = var.tags
}

# Backup Plan
resource "aws_backup_plan" "this" {
  count = local.create_count

  name = var.plan_name

  dynamic "rule" {
    for_each = var.rules
    content {
      rule_name         = rule.value.name
      target_vault_name = lookup(rule.value, "target_vault_name", var.vault_name)
      schedule          = rule.value.schedule
      start_window      = lookup(rule.value, "start_window", 60)
      completion_window = lookup(rule.value, "completion_window", 180)
      enable_continuous_backup = lookup(rule.value, "enable_continuous_backup", false)

      dynamic "lifecycle" {
        for_each = lookup(rule.value, "lifecycle", null) != null ? [rule.value.lifecycle] : []
        content {
          cold_storage_after = lookup(lifecycle.value, "cold_storage_after", 0)
          delete_after       = lookup(lifecycle.value, "delete_after", null)
        }
      }

      dynamic "copy_action" {
        for_each = lookup(rule.value, "copy_actions", [])
        content {
          destination_vault_arn = copy_action.value.destination_vault_arn

          dynamic "lifecycle" {
            for_each = lookup(copy_action.value, "lifecycle", null) != null ? [copy_action.value.lifecycle] : []
            content {
              cold_storage_after = lookup(lifecycle.value, "cold_storage_after", 0)
              delete_after       = lookup(lifecycle.value, "delete_after", null)
            }
          }
        }
      }

      recovery_point_tags = lookup(rule.value, "recovery_point_tags", {})
    }
  }

  tags = var.tags
}

# Backup Selection
resource "aws_backup_selection" "this" {
  for_each = local.create_count > 0 ? {
    for selection in var.selections : selection.name => selection
  } : {}

  name         = each.value.name
  plan_id      = aws_backup_plan.this[0].id
  iam_role_arn = module.backup_role[0].role_arn

  resources = lookup(each.value, "resources", [])
  not_resources = lookup(each.value, "not_resources", [])

  dynamic "selection_tag" {
    for_each = lookup(each.value, "selection_tags", [])
    content {
      type  = selection_tag.value.type
      key   = selection_tag.value.key
      value = selection_tag.value.value
    }
  }

  dynamic "condition" {
    for_each = lookup(each.value, "conditions", null) != null ? [each.value.conditions] : []
    content {
      dynamic "string_equals" {
        for_each = lookup(condition.value, "string_equals", [])
        content {
          key   = string_equals.value.key
          value = string_equals.value.value
        }
      }

      dynamic "string_not_equals" {
        for_each = lookup(condition.value, "string_not_equals", [])
        content {
          key   = string_not_equals.value.key
          value = string_not_equals.value.value
        }
      }

      dynamic "string_like" {
        for_each = lookup(condition.value, "string_like", [])
        content {
          key   = string_like.value.key
          value = string_like.value.value
        }
      }

      dynamic "string_not_like" {
        for_each = lookup(condition.value, "string_not_like", [])
        content {
          key   = string_not_like.value.key
          value = string_not_like.value.value
        }
      }
    }
  }
}

# IAM Role for Backup
module "backup_role" {
  source = "../iam-role"
  count  = local.create_count

  name = "${var.plan_name}-backup-role"

  assume_role_policy_statements = [
    {
      effect  = "Allow"
      actions = ["sts:AssumeRole"]
      principals = {
        type        = "Service"
        identifiers = ["backup.amazonaws.com"]
      }
    }
  ]

  inline_policy_statements = {
    BackupAccess = {
      effect    = "Allow"
      actions = [
        "ec2:DescribeVolumes",
        "ec2:DescribeSnapshots",
        "ec2:CreateTags",
        "ec2:CreateSnapshot",
        "ec2:DeleteSnapshot",
        "rds:DescribeDBInstances",
        "rds:DescribeDBClusters",
        "rds:ListTagsForResource",
        "rds:AddTagsToResource",
        "rds:CreateDBSnapshot",
        "rds:DeleteDBSnapshot",
        "dynamodb:DescribeTable",
        "dynamodb:ListTagsOfResource",
        "dynamodb:CreateBackup",
        "dynamodb:DeleteBackup",
        "efs:DescribeFileSystems",
        "efs:DescribeBackupPolicy",
        "efs:PutBackupPolicy",
        "fsx:DescribeFileSystems",
        "fsx:CreateBackup",
        "fsx:DeleteBackup",
        "storagegateway:ListGateways",
        "storagegateway:ListVolumes",
        "storagegateway:CreateSnapshot",
        "storagegateway:DeleteSnapshot"
      ]
      resources = ["*"]
    }
  }

  tags = var.tags
}
