locals {
  create_count = var.create ? 1 : 0

  # Security group name configuration
  security_group_name        = var.name_prefix != null ? null : var.name
  security_group_name_prefix = var.name_prefix != null ? var.name_prefix : null

  # Predefined security group rules (common patterns)
  predefined_rules = {
    "all-all" = {
      from_port   = 0
      to_port     = 65535
      protocol    = "all"
      description = "Allow all traffic"
    }
    "all-tcp" = {
      from_port   = 0
      to_port     = 65535
      protocol    = "tcp"
      description = "Allow all TCP traffic"
    }
    "all-udp" = {
      from_port   = 0
      to_port     = 65535
      protocol    = "udp"
      description = "Allow all UDP traffic"
    }
    "http-80-tcp" = {
      from_port   = 80
      to_port     = 80
      protocol    = "tcp"
      description = "HTTP"
    }
    "https-443-tcp" = {
      from_port   = 443
      to_port     = 443
      protocol    = "tcp"
      description = "HTTPS"
    }
    "postgresql-tcp" = {
      from_port   = 5432
      to_port     = 5432
      protocol    = "tcp"
      description = "PostgreSQL"
    }
    "mysql-tcp" = {
      from_port   = 3306
      to_port     = 3306
      protocol    = "tcp"
      description = "MySQL"
    }
    "mssql-tcp" = {
      from_port   = 1433
      to_port     = 1433
      protocol    = "tcp"
      description = "MSSQL"
    }
    "redis-tcp" = {
      from_port   = 6379
      to_port     = 6379
      protocol    = "tcp"
      description = "Redis"
    }
    "ssh-tcp" = {
      from_port   = 22
      to_port     = 22
      protocol    = "tcp"
      description = "SSH"
    }
  }
}

