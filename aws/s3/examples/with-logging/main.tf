module "s3_bucket" {
  source = "../../"

  bucket = "my-app-bucket"

  versioning = {
    enabled = true
  }

  logging = {
    target_bucket = "my-logging-bucket"
    target_prefix = "s3/my-app-bucket/"
  }

  server_side_encryption_configuration = {
    rule = {
      apply_server_side_encryption_by_default = {
        sse_algorithm     = "aws:kms"
        kms_master_key_id = "arn:aws:kms:us-east-1:123456789012:key/12345678-1234-1234-1234-123456789012"
      }
    }
  }

  lifecycle_rule = [
    {
      id     = "transition-to-ia"
      status = "Enabled"
      transition = [
        {
          days          = 30
          storage_class = "STANDARD_IA"
        },
        {
          days          = 90
          storage_class = "GLACIER"
        }
      ]
    }
  ]

  tags = {
    Environment = "production"
  }
}
