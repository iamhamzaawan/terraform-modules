module "rds" {
  source = "../../"

  identifier  = "monitored-db"
  engine      = "postgres"
  engine_version = "15.4"
  instance_class = "db.t3.medium"

  allocated_storage = 100
  storage_encrypted = true

  db_name  = "mydb"
  username = "admin"
  create_random_password = true

  subnet_ids = ["subnet-12345678", "subnet-87654321"]
  vpc_id     = "vpc-12345678"

  create_security_group = true
  allowed_security_group_ids = ["sg-12345678"]

  # Enhanced monitoring
  create_monitoring_role = true
  monitoring_interval   = 60

  # Performance Insights
  performance_insights_enabled = true
  performance_insights_kms_key_id = "arn:aws:kms:us-east-1:123456789012:key/12345678-1234-1234-1234-123456789012"

  # CloudWatch Logs
  enabled_cloudwatch_logs_exports = ["postgresql", "upgrade"]

  # Parameter group
  parameters = [
    {
      name  = "shared_preload_libraries"
      value = "pg_stat_statements"
    }
  ]

  tags = {
    Environment = "production"
  }
}
