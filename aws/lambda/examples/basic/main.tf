module "lambda" {
  source = "../../"

  function_name = "hello-world"
  handler       = "index.handler"
  runtime       = "python3.11"
  filename      = "function.zip"

  create_iam_role = true
  inline_policy_statements = {
    CloudWatchLogs = {
      effect    = "Allow"
      actions   = ["logs:CreateLogGroup", "logs:CreateLogStream", "logs:PutLogEvents"]
      resources = ["*"]
    }
  }

  environment_variables = {
    ENVIRONMENT = "production"
  }

  tags = {
    Service = "api"
  }
}
