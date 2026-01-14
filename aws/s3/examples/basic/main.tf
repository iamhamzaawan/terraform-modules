module "s3_bucket" {
  source = "../../"

  bucket = "my-app-bucket"

  versioning = {
    enabled = true
  }

  server_side_encryption_configuration = {
    rule = {
      apply_server_side_encryption_by_default = {
        sse_algorithm = "AES256"
      }
    }
  }

  tags = {
    Environment = "production"
    Service     = "app"
  }
}
