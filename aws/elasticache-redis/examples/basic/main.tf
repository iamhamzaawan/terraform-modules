module "redis" {
  source = "../../"

  name      = "my-redis"
  node_type = "cache.t4g.small"
  subnet_ids = ["subnet-12345678", "subnet-87654321"]
  vpc_id    = "vpc-12345678"

  allowed_security_group_ids = ["sg-12345678"]

  tags = {
    Environment = "production"
  }
}
