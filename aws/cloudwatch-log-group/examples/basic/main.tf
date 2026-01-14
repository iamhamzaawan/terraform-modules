module "log_group" {
  source = "../../"

  name              = "/aws/lambda/my-function"
  retention_in_days = 30

  tags = {
    Service = "lambda"
  }
}
