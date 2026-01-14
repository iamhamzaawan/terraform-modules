module "sns_topic" {
  source = "../../"

  name = "my-topic"

  tags = {
    Environment = "production"
  }
}
