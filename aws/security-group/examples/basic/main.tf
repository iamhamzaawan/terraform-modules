module "security_group" {
  source = "../../"

  name        = "web-sg"
  description = "Security group for web servers"
  vpc_id      = "vpc-12345678"

  ingress_rules = ["http-80-tcp", "https-443-tcp"]
  egress_rules  = ["all-all"]

  tags = {
    Service = "web"
  }
}
