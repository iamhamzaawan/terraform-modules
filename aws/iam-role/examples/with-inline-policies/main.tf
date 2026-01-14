module "iam_role" {
  source = "../../"

  name = "app-role"

  assume_role_policy_statements = [
    {
      effect  = "Allow"
      actions = ["sts:AssumeRole"]
      principals = {
        type        = "Service"
        identifiers = ["ec2.amazonaws.com"]
      }
    }
  ]

  inline_policy_statements = {
    S3Access = {
      effect    = "Allow"
      actions   = ["s3:GetObject", "s3:PutObject"]
      resources = ["arn:aws:s3:::my-bucket/*"]
    }
    SecretsAccess = {
      effect    = "Allow"
      actions   = ["secretsmanager:GetSecretValue"]
      resources = ["arn:aws:secretsmanager:*:*:secret:myapp/*"]
    }
  }

  tags = {
    Service = "app"
  }
}
