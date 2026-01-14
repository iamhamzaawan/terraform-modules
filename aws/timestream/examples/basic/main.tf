resource "random_password" "timestream_password" {
  length  = 32
  special = false
}

module "timestream" {
  source = "../../"

  name              = "my-timestream-db"
  db_instance_type  = "db.influxdb.medium"
  allocated_storage = 100
  bucket            = "my-timestream-bucket"
  organization      = "my-org"
  username          = "admin"
  password          = random_password.timestream_password.result

  vpc_security_group_ids = ["sg-12345678"]
  vpc_subnet_ids         = ["subnet-12345678", "subnet-87654321"]

  tags = {
    Environment = "production"
  }
}
