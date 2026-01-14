module "route53_zone" {
  source = "../../"

  zone_name = "example.com"

  records = {
    www = {
      name = "www.example.com"
      type = "A"
      alias = {
        name                   = "d1234abcdef.cloudfront.net"
        zone_id                = "Z2FDTNDATAQYW2"
        evaluate_target_health = false
      }
    }
    api = {
      name = "api.example.com"
      type = "A"
      alias = {
        name                   = module.alb.dns_name
        zone_id                = module.alb.zone_id
        evaluate_target_health = true
      }
    }
  }

  tags = {
    Environment = "production"
  }
}
