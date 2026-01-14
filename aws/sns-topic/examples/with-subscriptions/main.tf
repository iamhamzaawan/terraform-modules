module "sns_topic" {
  source = "../../"

  name = "alerts-topic"

  subscriptions = {
    email = {
      protocol = "email"
      endpoint = "admin@example.com"
    }
    sms = {
      protocol = "sms"
      endpoint = "+1234567890"
    }
    sqs = {
      protocol = "sqs"
      endpoint = "arn:aws:sqs:us-east-1:123456789012:my-queue"
    }
  }

  tags = {
    Service = "monitoring"
  }
}
