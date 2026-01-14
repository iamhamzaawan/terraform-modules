# IAM Role for EventBridge Scheduler
module "scheduler_role" {
  source = "../iam-role"
  count  = local.create_count

  name = "ec2-schedule-role"

  assume_role_policy_statements = [
    {
      effect  = "Allow"
      actions = ["sts:AssumeRole"]
      principals = {
        type        = "Service"
        identifiers = ["scheduler.amazonaws.com"]
      }
    }
  ]

  inline_policy_statements = {
    EC2Schedule = {
      effect    = "Allow"
      actions   = ["ec2:StartInstances", "ec2:StopInstances"]
      resources = ["*"]
    }
  }

  tags = var.tags
}

# EventBridge Scheduler Group
resource "aws_scheduler_schedule_group" "this" {
  count = local.create_count

  name = var.schedule_group_name

  tags = var.tags
}

# Schedule for starting instances
resource "aws_scheduler_schedule" "start" {
  count = local.create_count

  name                         = "start-schedule"
  group_name                   = aws_scheduler_schedule_group.this[0].name
  schedule_expression_timezone = var.timezone
  schedule_expression          = var.start_schedule

  flexible_time_window {
    mode                        = var.flexible_time_window_mode
    maximum_window_in_minutes   = var.flexible_time_window_maximum_window_in_minutes
  }

  target {
    arn      = "arn:aws:scheduler:::aws-sdk:ec2:startInstances"
    role_arn = module.scheduler_role[0].role_arn
    input = jsonencode({
      InstanceIds = var.instance_ids
    })
  }

  tags = var.tags
}

# Schedule for stopping instances
resource "aws_scheduler_schedule" "stop" {
  count = local.create_count

  name                         = "stop-schedule"
  group_name                   = aws_scheduler_schedule_group.this[0].name
  schedule_expression_timezone = var.timezone
  schedule_expression          = var.stop_schedule

  flexible_time_window {
    mode                        = var.flexible_time_window_mode
    maximum_window_in_minutes   = var.flexible_time_window_maximum_window_in_minutes
  }

  target {
    arn      = "arn:aws:scheduler:::aws-sdk:ec2:stopInstances"
    role_arn = module.scheduler_role[0].role_arn
    input = jsonencode({
      InstanceIds = var.instance_ids
    })
  }

  tags = var.tags
}

# Tag instances to indicate they are power scheduled
resource "aws_ec2_tag" "power_scheduled" {
  for_each = local.create_count > 0 && var.tag_instances ? toset(var.instance_ids) : []

  resource_id = each.value
  key         = var.power_scheduled_tag_key
  value       = var.power_scheduled_tag_value
}
