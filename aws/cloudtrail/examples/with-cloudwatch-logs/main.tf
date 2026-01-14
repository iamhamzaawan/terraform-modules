module "cloudtrail" {
  source = "../../"

  name            = "audit-trail"
  s3_bucket_name  = "my-cloudtrail-logs"
  cloud_watch_logs_group_name = "CloudTrail/AuditTrail"

  tags = {
    Environment = "production"
  }
}
