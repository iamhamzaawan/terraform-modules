module "kms_key" {
  source = "../../"

  description = "KMS key for application encryption"
  aliases     = ["app-key"]

  enable_key_rotation = true

  key_users = [
    "arn:aws:iam::123456789012:user/admin"
  ]

  key_service_users = [
    "arn:aws:iam::123456789012:role/app-role"
  ]

  tags = {
    Environment = "production"
    Service     = "app"
  }
}
