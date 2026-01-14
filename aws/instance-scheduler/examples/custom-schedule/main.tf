module "instance_scheduler" {
  source = "../../"

  schedule_group_name = "Production_Instance_Scheduler"

  instance_ids = [
    "i-1234567890abcdef0",
    "i-0987654321fedcba0",
    "i-abcdef1234567890"
  ]

  # Start instances at 6 AM UTC every weekday
  start_schedule = "cron(0 6 ? * MON-FRI *)"
  
  # Stop instances at 10 PM UTC every weekday
  stop_schedule = "cron(0 22 ? * MON-FRI *)"
  
  timezone = "UTC"

  tag_instances = true
  power_scheduled_tag_key   = "auto_scheduled"
  power_scheduled_tag_value = "enabled"

  tags = {
    Environment = "production"
    Team        = "platform"
  }
}
