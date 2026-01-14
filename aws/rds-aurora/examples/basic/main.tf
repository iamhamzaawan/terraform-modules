module "aurora" {
  source = "../../"

  name          = "my-aurora"
  engine        = "aurora-postgresql"
  engine_version = "15.4"
  instance_class = "db.r6g.large"

  instances = {
    instance-1 = {}
    instance-2 = {}
  }

  subnet_ids = ["subnet-12345678", "subnet-87654321"]
  vpc_id     = "vpc-12345678"

  create_security_group = true
  allowed_security_group_ids = ["sg-12345678"]

  database_name = "mydb"
  master_username = "admin"
  create_random_password = true

  tags = {
    Environment = "production"
  }
}
