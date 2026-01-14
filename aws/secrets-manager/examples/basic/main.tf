module "secrets" {
  source = "../../"

  secrets = {
    api_key = {
      name        = "/config/myapp/api-key"
      description = "API key for my application"
      value       = "my-secret-value"
    }
  }

  tags = {
    Environment = "production"
  }
}
