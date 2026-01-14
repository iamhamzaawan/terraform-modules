module "lambda" {
  source = "../../"

  function_name = "api-handler"
  handler       = "index.handler"
  runtime       = "nodejs20.x"
  filename      = "function.zip"

  create_function_url              = true
  function_url_authorization_type  = "AWS_IAM"

  function_url_cors = {
    allow_origins = ["https://example.com"]
    allow_methods = ["GET", "POST", "OPTIONS"]
    allow_headers = ["Content-Type", "Authorization"]
    max_age       = 300
  }

  create_iam_role = true
  inline_policy_statements = {
    SecretsAccess = {
      effect    = "Allow"
      actions   = ["secretsmanager:GetSecretValue"]
      resources = ["arn:aws:secretsmanager:*:*:secret:myapp/*"]
    }
  }

  tags = {
    Service = "api"
  }
}
