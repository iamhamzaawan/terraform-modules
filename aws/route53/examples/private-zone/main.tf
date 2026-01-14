module "route53_private_zone" {
  source = "../../"

  zone_name   = "internal.example.com"
  zone_comment = "Internal domain"
  private_zone = true
  vpc_id      = "vpc-12345678"

  records = {
    db = {
      name    = "db.internal.example.com"
      type    = "CNAME"
      ttl     = 300
      records = ["mydb.123456789012.us-east-1.rds.amazonaws.com"]
    }
    redis = {
      name    = "redis.internal.example.com"
      type    = "CNAME"
      ttl     = 300
      records = ["my-redis.abc123.cache.amazonaws.com"]
    }
  }

  tags = {
    Environment = "production"
  }
}
