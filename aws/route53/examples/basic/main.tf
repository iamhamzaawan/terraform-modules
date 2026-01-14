module "route53_zone" {
  source = "../../"

  zone_name = "example.com"
  zone_comment = "Example domain zone"

  records = {
    www = {
      name    = "www.example.com"
      type    = "A"
      ttl     = 300
      records = ["192.0.2.1"]
    }
    api = {
      name    = "api.example.com"
      type    = "A"
      ttl     = 300
      records = ["192.0.2.2"]
    }
  }

  tags = {
    Environment = "production"
  }
}
