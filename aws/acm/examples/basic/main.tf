module "acm_certificate" {
  source = "../../"

  domain_name              = "example.com"
  subject_alternative_names = ["*.example.com"]
  zone_id                  = "Z1234567890ABC"

  tags = {
    Environment = "production"
  }
}
