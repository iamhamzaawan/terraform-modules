module "acm_certificate" {
  source = "../../"

  domain_name              = "example.com"
  subject_alternative_names = ["*.example.com"]
  create_validation_records = false

  tags = {
    Environment = "production"
  }
}
