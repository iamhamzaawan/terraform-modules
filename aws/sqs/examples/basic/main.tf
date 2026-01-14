module "sqs_queue" {
  source = "../../"

  name = "my-queue"

  tags = {
    Environment = "production"
  }
}
