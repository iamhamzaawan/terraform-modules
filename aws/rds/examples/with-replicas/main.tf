resource "random_password" "db_password" {
  length  = 32
  special = true
}

module "rds" {
  source = "../../"

  identifier  = "primary-db"
  engine      = "mysql"
  engine_version = "8.0"
  instance_class = "db.t3.medium"

  allocated_storage = 100
  storage_encrypted = true
  multi_az          = true

  db_name  = "mydb"
  username = "admin"
  create_random_password = true

  subnet_ids = ["subnet-12345678", "subnet-87654321"]
  vpc_id     = "vpc-12345678"

  create_security_group = true
  allowed_security_group_ids = ["sg-12345678"]

  replicas = {
    replica-1 = {
      instance_class = "db.t3.medium"
      publicly_accessible = false
    }
    replica-2 = {
      instance_class = "db.t3.small"
      publicly_accessible = false
    }
  }

  backup_retention_period = 7
  backup_window          = "03:00-04:00"
  maintenance_window     = "mon:04:00-mon:05:00"

  tags = {
    Environment = "production"
  }
}
