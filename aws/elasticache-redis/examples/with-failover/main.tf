module "redis" {
  source = "../../"

  name      = "my-redis"
  node_type = "cache.m7g.large"
  subnet_ids = ["subnet-12345678", "subnet-87654321", "subnet-11223344"]
  vpc_id    = "vpc-12345678"

  automatic_failover_enabled = true
  multi_az_enabled          = true
  num_node_groups           = 1
  replicas_per_node_group   = 2

  at_rest_encryption_enabled = true
  transit_encryption_enabled = true

  allowed_security_group_ids = ["sg-12345678"]

  snapshot_retention_limit = 7
  snapshot_window          = "02:00-03:00"
  maintenance_window       = "sat:03:00-sat:05:00"

  tags = {
    Environment = "production"
  }
}
