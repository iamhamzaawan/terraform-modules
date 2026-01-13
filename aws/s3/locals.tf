data "aws_caller_identity" "current" {}

locals {
  create_count = var.create ? 1 : 0
  bucket_id    = var.create ? aws_s3_bucket.this[0].id : null
  bucket_arn   = var.create ? aws_s3_bucket.this[0].arn : null

  # Common S3 actions for log delivery policies (all use the same action)
  log_delivery_actions = ["s3:PutObject"]

  # Common condition for log delivery policies
  log_delivery_condition = {
    StringEquals = {
      "s3:x-amz-acl" = "bucket-owner-full-control"
    }
  }

  # Generate ELB log delivery policy statement
  elb_log_delivery_policy = var.attach_elb_log_delivery_policy ? {
    Sid    = "AllowELBLogDelivery"
    Effect = "Allow"
    Principal = {
      Service = "delivery.logs.amazonaws.com"
    }
    Action   = local.log_delivery_actions
    Resource = "${local.bucket_arn}/*"
    Condition = local.log_delivery_condition
  } : null

  # Generate access log delivery policy statements (one per source account)
  access_log_delivery_policies = var.attach_access_log_delivery_policy ? [
    for account_id in var.access_log_delivery_policy_source_accounts : {
      Sid    = "AllowAccessLogDelivery-${account_id}"
      Effect = "Allow"
      Principal = {
        Service = "logging.s3.amazonaws.com"
      }
      Action   = local.log_delivery_actions
      Resource = "${local.bucket_arn}/*"
      Condition = {
        StringEquals = merge(
          local.log_delivery_condition.StringEquals,
          {
            "aws:SourceAccount" = account_id
          }
        )
      }
    }
  ] : []

  # Generate LB log delivery policy statement
  lb_log_delivery_policy = var.attach_lb_log_delivery_policy ? {
    Sid    = "AllowLBLogDelivery"
    Effect = "Allow"
    Principal = {
      Service = "delivery.logs.amazonaws.com"
    }
    Action   = local.log_delivery_actions
    Resource = "${local.bucket_arn}/*"
    Condition = {
      StringEquals = merge(
        local.log_delivery_condition.StringEquals,
        {
          "aws:SourceAccount" = data.aws_caller_identity.current.account_id
        }
      )
    }
  } : null

  # Generate deny insecure transport policy statement
  deny_insecure_transport_policy = var.attach_deny_insecure_transport_policy ? {
    Sid    = "DenyInsecureTransport"
    Effect = "Deny"
    Principal = "*"
    Action   = "s3:*"
    Resource = [
      local.bucket_arn,
      "${local.bucket_arn}/*"
    ]
    Condition = {
      Bool = {
        "aws:SecureTransport" = "false"
      }
    }
  } : null

  # Combine all policy statements (custom + auto-generated)
  bucket_policy_statements = concat(
    var.bucket_policy_statements,
    compact([
      local.elb_log_delivery_policy,
      local.lb_log_delivery_policy,
      local.deny_insecure_transport_policy
    ]),
    local.access_log_delivery_policies
  )
}

