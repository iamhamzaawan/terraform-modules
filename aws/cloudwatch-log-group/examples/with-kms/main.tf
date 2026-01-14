module "log_group" {
  source = "../../"

  name              = "/aws/lambda/my-function"
  retention_in_days = 90
  kms_key_id        = "arn:aws:kms:us-east-1:123456789012:key/12345678-1234-1234-1234-123456789012"

  tags = {
    Service = "lambda"
  }
}
