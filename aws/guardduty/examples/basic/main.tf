module "guardduty" {
  source = "../../"

  enable = true

  tags = {
    Environment = "production"
  }
}
