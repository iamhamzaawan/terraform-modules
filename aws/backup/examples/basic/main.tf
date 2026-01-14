module "backup" {
  source = "../../"

  vault_name = "my-backup-vault"
  plan_name  = "daily-backup"

  rules = [
    {
      name     = "daily"
      schedule = "cron(0 1 * * ? *)"
      lifecycle = {
        delete_after = 30
      }
    }
  ]

  selections = [
    {
      name = "by-tag"
      selection_tags = [
        {
          type  = "STRINGEQUALS"
          key   = "Backup"
          value = "true"
        }
      ]
    }
  ]

  tags = {
    Environment = "production"
  }
}
