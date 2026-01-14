module "ec2_instance" {
  source = "../../"

  name         = "web-server"
  ami          = "ami-0c55b159cbfafe1f0" # Amazon Linux 2023
  instance_type = "t3.micro"
  key_name     = "my-key-pair"
  subnet_id    = "subnet-12345678"

  root_block_device = [
    {
      volume_type = "gp3"
      volume_size = 20
      encrypted   = true
    }
  ]

  tags = {
    Environment = "dev"
    Service    = "web"
  }
}
