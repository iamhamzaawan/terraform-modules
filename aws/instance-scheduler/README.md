# Instance Scheduler Module

This module manages AWS EventBridge Scheduler to automatically start and stop EC2 instances on a schedule.

## Features

- Create EventBridge Scheduler schedules for starting/stopping instances
- Automatic IAM role creation (reusing iam-role module)
- Flexible time window support
- Automatic tagging of scheduled instances
- Configurable timezone support

## Usage

### Basic Example

```hcl
module "instance_scheduler" {
  source = "git::https://github.com/your-org/terraform-modules.git//aws/instance-scheduler?ref=instance-scheduler/v1.0.0"

  instance_ids = [
    "i-1234567890abcdef0",
    "i-0987654321fedcba0"
  ]

  start_schedule = "cron(0 8 ? * MON-FRI *)"  # 8 AM weekdays
  stop_schedule  = "cron(0 18 ? * MON-FRI *)" # 6 PM weekdays
  timezone       = "America/New_York"

  tags = {
    Environment = "production"
  }
}
```

### With Flexible Time Window

```hcl
module "instance_scheduler" {
  source = "git::https://github.com/your-org/terraform-modules.git//aws/instance-scheduler?ref=instance-scheduler/v1.0.0"

  instance_ids = ["i-1234567890abcdef0"]

  start_schedule = "cron(0 8 ? * MON-FRI *)"
  stop_schedule  = "cron(0 18 ? * MON-FRI *)"

  flexible_time_window_mode              = "FLEXIBLE"
  flexible_time_window_maximum_window_in_minutes = 30

  tags = {
    Environment = "production"
  }
}
```

## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.7.5 |
| <a name="requirement_aws"></a> [aws](#requirement\_aws) | >= 4.0.0 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_aws"></a> [aws](#provider\_aws) | >= 4.0.0 |

## Resources

| Name | Type |
|------|------|
| [aws_scheduler_schedule_group.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/scheduler_schedule_group) | resource |
| [aws_scheduler_schedule.start](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/scheduler_schedule) | resource |
| [aws_scheduler_schedule.stop](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/scheduler_schedule) | resource |
| [aws_ec2_tag.power_scheduled](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/ec2_tag) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_instance_ids"></a> [instance_ids](#input\_instance_ids) | List of EC2 instance IDs to schedule | `list(string)` | n/a | yes |
| <a name="input_start_schedule"></a> [start_schedule](#input\_start_schedule) | Schedule expression for starting instances | `string` | `"cron(0 8 ? * MON-FRI *)"` | no |
| <a name="input_stop_schedule"></a> [stop_schedule](#input\_stop_schedule) | Schedule expression for stopping instances | `string` | `"cron(0 18 ? * MON-FRI *)"` | no |
| <a name="input_timezone"></a> [timezone](#input\_timezone) | Timezone for schedule expressions | `string` | `"UTC"` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_schedule_group_name"></a> [schedule_group_name](#output\_schedule_group_name) | EventBridge Scheduler group name |
| <a name="output_start_schedule_arn"></a> [start_schedule_arn](#output\_start_schedule_arn) | ARN of the start schedule |
| <a name="output_stop_schedule_arn"></a> [stop_schedule_arn](#output\_stop_schedule_arn) | ARN of the stop schedule |
