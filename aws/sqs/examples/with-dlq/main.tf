module "sqs_queue" {
  source = "../../"

  name         = "my-queue"
  create_dlq   = true
  max_receive_count = 5

  visibility_timeout_seconds = 60
  message_retention_seconds  = 345600

  tags = {
    Environment = "production"
  }
}
