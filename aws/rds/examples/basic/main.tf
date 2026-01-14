module "rds" {
  source = "../../"

  identifier  = "my-database"
  engine      = "postgres"
  engine_version = "15.4"
  instance_class = "db.t3.micro"

  allocated_storage = 20
  storage_encrypted = true

  db_name  = "mydb"
  username = "admin"
  password = "ChangeMe123!" # Use random_password or secrets manager in production

  subnet_ids = ["subnet-12345678", "subnet-87654321"]
  vpc_id     = "vpc-12345678"

  create_security_group = true
  allowed_cidr_blocks   = ["10.0.0.0/16"]

  tags = {
    Environment = "dev"
  }
}
