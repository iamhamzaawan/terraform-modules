module "iam_role" {
  source = "../../"

  name = "my-role"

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

  managed_policy_arns = [
    "arn:aws:iam::aws:policy/AmazonS3ReadOnlyAccess"
  ]

  tags = {
    Service = "app"
  }
}
