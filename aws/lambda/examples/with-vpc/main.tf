module "lambda" {
  source = "../../"

  function_name = "vpc-lambda"
  handler       = "index.handler"
  runtime       = "python3.11"
  filename      = "function.zip"

  vpc_config = {
    subnet_ids         = ["subnet-12345678", "subnet-87654321"]
    security_group_ids = ["sg-12345678"]
  }

  create_iam_role = true
  managed_policy_arns = [
    "arn:aws:iam::aws:policy/service-role/AWSLambdaVPCAccessExecutionRole"
  ]

  inline_policy_statements = {
    RDSAccess = {
      effect    = "Allow"
      actions   = ["rds-db:connect"]
      resources = ["arn:aws:rds-db:us-east-1:123456789012:dbuser:*/lambda-user"]
    }
  }

  timeout = 30
  memory_size = 512

  tags = {
    Service = "data-processing"
  }
}
