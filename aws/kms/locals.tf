locals {
  create_count = var.create ? 1 : 0

  # Common KMS actions
  kms_key_owner_actions = [
    "kms:*"
  ]

  kms_key_administrator_actions = [
    "kms:Create*",
    "kms:Describe*",
    "kms:Enable*",
    "kms:List*",
    "kms:Put*",
    "kms:Update*",
    "kms:Revoke*",
    "kms:Disable*",
    "kms:Get*",
    "kms:Delete*",
    "kms:TagResource",
    "kms:UntagResource",
    "kms:ScheduleKeyDeletion",
    "kms:CancelKeyDeletion"
  ]

  kms_key_user_actions = [
    "kms:Decrypt",
    "kms:Encrypt",
    "kms:ReEncrypt*",
    "kms:GenerateDataKey*",
    "kms:DescribeKey"
  ]

  # Generate key owner policy statements
  key_owner_statements = [
    for arn in var.key_owners : {
      Sid    = "AllowKeyOwner-${replace(replace(arn, ":", "-"), "/", "-")}"
      Effect = "Allow"
      Principal = {
        AWS = arn
      }
      Action   = local.kms_key_owner_actions
      Resource = "*"
    }
  ]

  # Generate key administrator policy statements
  key_administrator_statements = [
    for arn in var.key_administrators : {
      Sid    = "AllowKeyAdministrator-${replace(replace(arn, ":", "-"), "/", "-")}"
      Effect = "Allow"
      Principal = {
        AWS = arn
      }
      Action   = local.kms_key_administrator_actions
      Resource = "*"
    }
  ]

  # Generate key user policy statements
  key_user_statements = [
    for arn in var.key_users : {
      Sid    = "AllowKeyUser-${replace(replace(arn, ":", "-"), "/", "-")}"
      Effect = "Allow"
      Principal = {
        AWS = arn
      }
      Action   = local.kms_key_user_actions
      Resource = "*"
    }
  ]

  # Combine all policy statements
  key_policy_statements = concat(
    local.key_owner_statements,
    local.key_administrator_statements,
    local.key_user_statements
  )
}

