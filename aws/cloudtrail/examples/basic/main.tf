module "cloudtrail" {
  source = "../../"

  name            = "audit-trail"
  s3_bucket_name  = "my-cloudtrail-logs"

  tags = {
    Environment = "production"
  }
}
