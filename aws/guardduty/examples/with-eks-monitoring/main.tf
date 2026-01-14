module "guardduty" {
  source = "../../"

  enable = true

  datasources = {
    kubernetes = {
      audit_logs = {
        enable = true
      }
    }
  }

  features = [
    {
      name   = "EKS_RUNTIME_MONITORING"
      status = "ENABLED"
      additional_configuration = [
        {
          name   = "EKS_ADDON_MANAGEMENT"
          status = "ENABLED"
        }
      ]
    }
  ]

  tags = {
    Environment = "production"
  }
}
