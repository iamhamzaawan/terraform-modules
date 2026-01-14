module "sqs_queue" {
  source = "../../"

  name      = "my-queue"
  fifo_queue = true
  content_based_deduplication = true

  tags = {
    Environment = "production"
  }
}
