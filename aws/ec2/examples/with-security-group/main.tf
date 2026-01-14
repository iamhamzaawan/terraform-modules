module "ec2_instance" {
  source = "../../"

  name         = "app-server"
  ami          = "ami-0c55b159cbfafe1f0"
  instance_type = "t3.small"
  subnet_id    = "subnet-12345678"
  vpc_id       = "vpc-12345678"

  create_security_group = true
  security_group_rules = {
    ingress_rules = ["ssh-tcp", "http-80-tcp", "https-443-tcp"]
    egress_rules  = ["all-all"]
  }

  root_block_device = [
    {
      volume_type = "gp3"
      volume_size = 50
      encrypted   = true
    }
  ]

  tags = {
    Environment = "production"
    Service     = "app"
  }
}
