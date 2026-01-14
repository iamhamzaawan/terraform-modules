module "ssm_parameters" {
  source = "../../"

  parameters = {
    app_config = {
      name        = "/config/myapp/environment"
      description = "Application environment"
      type        = "String"
      value       = "production"
    }
    api_key = {
      name        = "/config/myapp/api-key"
      description = "API key"
      type        = "SecureString"
      value       = "secret-api-key"
    }
  }

  tags = {
    Environment = "production"
  }
}
