module "ec2_instance" {
  source = "../../"

  name         = "data-server"
  ami          = "ami-0c55b159cbfafe1f0"
  instance_type = "m5.large"
  subnet_id    = "subnet-12345678"

  root_block_device = [
    {
      volume_type = "gp3"
      volume_size = 80
      encrypted   = true
    }
  ]

  ebs_block_device = [
    {
      device_name = "/dev/xvdb"
      volume_type = "gp3"
      volume_size = 200
      encrypted   = true
    },
    {
      device_name = "/dev/xvdc"
      volume_type = "gp3"
      volume_size = 200
      encrypted   = true
    }
  ]

  volume_tags = {
    Backup = "true"
  }

  tags = {
    Environment = "production"
    Service     = "data-processing"
  }
}
