module "secrets" {
  source = "../../"

  secrets = {
    database_password = {
      name                = "/config/myapp/db-password"
      description         = "Database password"
      rotation_enabled   = true
      rotation_lambda_arn = aws_lambda_function.rotation.arn
      rotation_rules = {
        automatically_after_days = 30
      }
      value = random_password.db_password.result
    }
  }

  tags = {
    Environment = "production"
  }
}

resource "random_password" "db_password" {
  length  = 32
  special = true
}
