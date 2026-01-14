module "security_group" {
  source = "../../"

  name        = "app-sg"
  description = "Security group for application servers"
  vpc_id      = "vpc-12345678"

  ingress_rules_with_cidr = [
    {
      from_port   = 8080
      to_port     = 8080
      protocol    = "tcp"
      cidr_blocks = ["10.0.0.0/16"]
      description = "Allow app port from VPC"
    }
  ]

  ingress_rules_with_source_security_group_id = [
    {
      from_port                = 3306
      to_port                  = 3306
      protocol                 = "tcp"
      source_security_group_id = "sg-12345678"
      description              = "Allow MySQL from database SG"
    }
  ]

  egress_rules = ["all-all"]

  tags = {
    Service = "app"
  }
}
