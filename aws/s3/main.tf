# S3 Bucket
resource "aws_s3_bucket" "this" {
  count  = local.create_count
  bucket = var.bucket

  tags = merge(
    var.tags,
    {
      Name = var.bucket
    }
  )
}

# S3 Bucket Public Access Block
resource "aws_s3_bucket_public_access_block" "this" {
  count  = local.create_count
  bucket = local.bucket_id

  block_public_acls       = var.block_public_acls
  block_public_policy     = var.block_public_policy
  ignore_public_acls      = var.ignore_public_acls
  restrict_public_buckets = var.restrict_public_buckets
}

# S3 Bucket Server-Side Encryption Configuration
resource "aws_s3_bucket_server_side_encryption_configuration" "this" {
  count  = local.create_count
  bucket = local.bucket_id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm     = var.server_side_encryption_configuration.rule.apply_server_side_encryption_by_default.sse_algorithm
      kms_master_key_id = try(var.server_side_encryption_configuration.rule.apply_server_side_encryption_by_default.kms_master_key_id, null)
    }
    bucket_key_enabled = try(var.server_side_encryption_configuration.rule.bucket_key_enabled, null)
  }
}

# S3 Bucket Versioning
resource "aws_s3_bucket_versioning" "this" {
  count  = local.create_count
  bucket = local.bucket_id

  versioning_configuration {
    status     = try(var.versioning.enabled, false) ? "Enabled" : "Disabled"
    mfa_delete = try(var.versioning.mfa_delete, false) ? "Enabled" : "Disabled"
  }
}

# S3 Bucket Logging
resource "aws_s3_bucket_logging" "this" {
  count  = local.create_count > 0 && var.logging != null ? 1 : 0
  bucket = local.bucket_id

  target_bucket = var.logging.target_bucket
  target_prefix = try(var.logging.target_prefix, null)
}

# S3 Bucket CORS Configuration
resource "aws_s3_bucket_cors_configuration" "this" {
  count  = local.create_count > 0 && length(var.cors_rule) > 0 ? 1 : 0
  bucket = local.bucket_id

  dynamic "cors_rule" {
    for_each = var.cors_rule
    content {
      allowed_headers = try(cors_rule.value.allowed_headers, null)
      allowed_methods = cors_rule.value.allowed_methods
      allowed_origins = cors_rule.value.allowed_origins
      expose_headers  = try(cors_rule.value.expose_headers, null)
      max_age_seconds = try(cors_rule.value.max_age_seconds, null)
    }
  }
}

# S3 Bucket Lifecycle Configuration
resource "aws_s3_bucket_lifecycle_configuration" "this" {
  count  = local.create_count > 0 && length(var.lifecycle_rule) > 0 ? 1 : 0
  bucket = local.bucket_id

  dynamic "rule" {
    for_each = var.lifecycle_rule
    content {
      id     = rule.value.id
      status = try(rule.value.enabled, true) ? "Enabled" : "Disabled"

      dynamic "abort_incomplete_multipart_upload" {
        for_each = try(rule.value.abort_incomplete_multipart_upload_days, null) != null ? [1] : []
        content {
          days_after_initiation = rule.value.abort_incomplete_multipart_upload_days
        }
      }

      dynamic "expiration" {
        for_each = try(rule.value.expiration, null) != null ? [rule.value.expiration] : []
        content {
          date                         = try(expiration.value.date, null)
          days                         = try(expiration.value.days, null)
          expired_object_delete_marker = try(expiration.value.expired_object_delete_marker, null)
        }
      }

      dynamic "filter" {
        for_each = try(rule.value.filter, null) != null ? [rule.value.filter] : []
        content {
          dynamic "and" {
            for_each = try(filter.value.and, null) != null ? [filter.value.and] : []
            content {
              prefix                   = try(and.value.prefix, null)
              tags                     = try(and.value.tags, null)
              object_size_greater_than = try(and.value.object_size_greater_than, null)
              object_size_less_than    = try(and.value.object_size_less_than, null)
            }
          }
          object_size_greater_than = try(filter.value.object_size_greater_than, null)
          object_size_less_than    = try(filter.value.object_size_less_than, null)
          prefix                   = try(filter.value.prefix, null)
          dynamic "tag" {
            for_each = try(filter.value.tag, null) != null ? [filter.value.tag] : []
            content {
              key   = tag.value.key
              value = tag.value.value
            }
          }
        }
      }

      dynamic "noncurrent_version_expiration" {
        for_each = try(rule.value.noncurrent_version_expiration, null) != null ? [rule.value.noncurrent_version_expiration] : []
        content {
          days                         = try(noncurrent_version_expiration.value.days, null)
          newer_noncurrent_versions    = try(noncurrent_version_expiration.value.newer_noncurrent_versions, null)
          noncurrent_days              = try(noncurrent_version_expiration.value.noncurrent_days, null)
        }
      }

      dynamic "noncurrent_version_transition" {
        for_each = try(rule.value.noncurrent_version_transition, null) != null ? rule.value.noncurrent_version_transition : []
        content {
          days          = noncurrent_version_transition.value.days
          storage_class = noncurrent_version_transition.value.storage_class
        }
      }

      dynamic "transition" {
        for_each = try(rule.value.transition, null) != null ? rule.value.transition : []
        content {
          date          = try(transition.value.date, null)
          days          = try(transition.value.days, null)
          storage_class = transition.value.storage_class
        }
      }
    }
  }
}

# S3 Bucket Policy
resource "aws_s3_bucket_policy" "this" {
  count  = local.create_count > 0 && length(local.bucket_policy_statements) > 0 ? 1 : 0
  bucket = local.bucket_id

  policy = jsonencode({
    Version   = "2012-10-17"
    Statement = local.bucket_policy_statements
  })
}

