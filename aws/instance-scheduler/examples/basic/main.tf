module "instance_scheduler" {
  source = "../../"

  instance_ids = [
    "i-1234567890abcdef0",
    "i-0987654321fedcba0"
  ]

  start_schedule = "cron(0 8 ? * MON-FRI *)"  # 8 AM weekdays
  stop_schedule  = "cron(0 18 ? * MON-FRI *)" # 6 PM weekdays
  timezone       = "America/New_York"

  tags = {
    Environment = "production"
    Service     = "scheduled-instances"
  }
}
