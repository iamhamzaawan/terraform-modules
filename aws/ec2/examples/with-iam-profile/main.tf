module "ec2_instance" {
  source = "../../"

  name         = "managed-instance"
  ami          = "ami-0c55b159cbfafe1f0"
  instance_type = "t3.medium"
  subnet_id    = "subnet-12345678"

  create_iam_instance_profile = true
  managed_policy_arns = [
    "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore",
    "arn:aws:iam::aws:policy/AmazonS3ReadOnlyAccess"
  ]

  inline_policy_statements = {
    SecretsAccess = {
      effect    = "Allow"
      actions   = ["secretsmanager:GetSecretValue"]
      resources = ["arn:aws:secretsmanager:*:*:secret:myapp/*"]
    }
  }

  root_block_device = [
    {
      volume_type = "gp3"
      volume_size = 100
      encrypted   = true
    }
  ]

  metadata_options = {
    http_endpoint               = "enabled"
    http_put_response_hop_limit = 2
    http_tokens                 = "required"
  }

  tags = {
    Environment = "production"
    ManagedBy  = "SSM"
  }
}
