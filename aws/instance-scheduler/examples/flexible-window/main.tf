module "instance_scheduler" {
  source = "../../"

  instance_ids = [
    "i-1234567890abcdef0",
    "i-0987654321fedcba0"
  ]

  start_schedule = "cron(0 8 ? * MON-FRI *)"
  stop_schedule  = "cron(0 18 ? * MON-FRI *)"
  timezone       = "Europe/London"

  flexible_time_window_mode              = "FLEXIBLE"
  flexible_time_window_maximum_window_in_minutes = 30

  tags = {
    Environment = "production"
  }
}
