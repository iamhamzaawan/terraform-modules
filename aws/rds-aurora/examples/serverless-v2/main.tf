module "aurora" {
  source = "../../"

  name          = "my-aurora"
  engine        = "aurora-postgresql"
  engine_version = "15.4"

  serverlessv2_scaling_configuration = {
    min_capacity = 0.5
    max_capacity = 16
  }

  instances = {
    instance-1 = {
      instance_class = "db.serverless"
    }
    instance-2 = {
      instance_class = "db.serverless"
    }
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
