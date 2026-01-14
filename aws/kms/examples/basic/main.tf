module "kms_key" {
  source = "../../"

  description = "KMS key for encryption"
  aliases     = ["my-key"]

  enable_key_rotation = true

  tags = {
    Environment = "production"
  }
}
