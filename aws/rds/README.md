# RDS Module

This module creates an AWS RDS database instance with configurable settings for backup, monitoring, and performance.

## Features

- Create RDS instances with configurable engine and version
- Automatic password generation or custom password
- Storage encryption with KMS
- Multi-AZ deployment support
- Automated backups with configurable retention
- CloudWatch Logs integration
- Performance Insights
- Enhanced monitoring with IAM role
- DB parameter groups
- DB option groups (for supported engines)
- Tagging support

## Usage

### Basic Example

```hcl
module "rds" {
  source = "git::https://github.com/your-org/terraform-modules.git//modules/rds?ref=rds/v1.0.0"

  identifier = "my-database"
  
  engine         = "postgres"
  engine_version = "14.9"
  family         = "postgres14"
  major_engine_version = "14"
  instance_class = "db.t4g.small"

  allocated_storage     = 20
  max_allocated_storage = 1000
  storage_type          = "gp3"
  storage_encrypted      = true

  db_name  = "mydb"
  username = "dbadmin"
  port     = 5432

  db_subnet_group_name   = "my-db-subnet-group"
  vpc_id                 = "vpc-12345678"

  # Security group configuration
  create_security_group = true
  security_group_ingress_with_source_security_group_id = [
    {
      rule                     = "postgresql-tcp"
      source_security_group_id = "sg-12345678"
      description              = "Allow PostgreSQL from application servers"
    }
  ]

  backup_retention_period = 7
  skip_final_snapshot     = false
  deletion_protection     = true

  tags = {
    Environment = "dev"
    Project     = "my-project"
  }
}
```

### With Replica Security Group

```hcl
# Primary database
module "rds" {
  source = "git::https://github.com/your-org/terraform-modules.git//modules/rds?ref=rds/v1.0.0"

  identifier = "my-database"
  
  engine         = "postgres"
  engine_version = "14.9"
  family         = "postgres14"
  major_engine_version = "14"
  instance_class = "db.t4g.small"

  allocated_storage     = 20
  max_allocated_storage = 1000
  storage_type          = "gp3"
  storage_encrypted      = true

  db_name  = "mydb"
  username = "dbadmin"
  port     = 5432

  db_subnet_group_name   = "my-db-subnet-group"
  vpc_id                 = "vpc-12345678"

  # Primary security group
  create_security_group = true
  security_group_ingress_with_source_security_group_id = [
    {
      rule                     = "postgresql-tcp"
      source_security_group_id = "sg-12345678"
      description              = "Allow PostgreSQL from application servers"
    }
  ]

  # Replica security group (optional, for use with replica instances)
  replica_security_group_ingress_with_source_security_group_id = [
    {
      rule                     = "postgresql-tcp"
      source_security_group_id = "sg-12345678"
      description              = "Allow PostgreSQL from application servers"
    },
    {
      rule                     = "postgresql-tcp"
      source_security_group_id = "sg-87654321"
      description              = "Allow PostgreSQL from db-proxy"
    }
  ]

  backup_retention_period = 7
  skip_final_snapshot     = false
  deletion_protection     = true

  tags = {
    Environment = "dev"
    Project     = "my-project"
  }
}

```

### With Replicas Created Within Module

```hcl
module "rds" {
  source = "git::https://github.com/your-org/terraform-modules.git//modules/rds?ref=rds/v1.0.0"

  identifier = "my-database"
  
  engine         = "postgres"
  engine_version = "14.9"
  family         = "postgres14"
  major_engine_version = "14"
  instance_class = "db.t4g.small"

  allocated_storage     = 20
  max_allocated_storage = 1000
  storage_type          = "gp3"
  storage_encrypted     = true

  db_name  = "mydb"
  username = "dbadmin"
  port     = 5432

  db_subnet_group_name   = "my-db-subnet-group"
  vpc_id                 = "vpc-12345678"

  # Primary security group
  create_security_group = true
  security_group_ingress_with_source_security_group_id = [
    {
      rule                     = "postgresql-tcp"
      source_security_group_id = "sg-12345678"
    }
  ]

  # Replica security group
  replica_security_group_ingress_with_source_security_group_id = [
    {
      rule                     = "postgresql-tcp"
      source_security_group_id = "sg-12345678"
    },
    {
      rule                     = "postgresql-tcp"
      source_security_group_id = "sg-87654321"  # db-proxy
    }
  ]

  # Create replicas within the module
  replicas = {
    replica-1 = {
      identifier_suffix = "replica-1"
      instance_class    = "db.t4g.small"
      allocated_storage = 20
      multi_az          = false
      create_db_parameter_group = true
      parameters = [
        {
          name  = "max_standby_archive_delay"
          value = "60000"
        }
      ]
    }
  }

  backup_retention_period = 7
  skip_final_snapshot     = false
  deletion_protection     = true

  tags = {
    Environment = "prod"
    Project     = "my-project"
  }
}
```

### With Performance Insights and Monitoring

```hcl
module "rds" {
  source = "git::https://github.com/your-org/terraform-modules.git//modules/rds?ref=rds/v1.0.0"

  identifier = "my-database"
  
  engine         = "postgres"
  engine_version = "14.9"
  family         = "postgres14"
  major_engine_version = "14"
  instance_class = "db.t4g.medium"

  allocated_storage     = 100
  max_allocated_storage = 2000
  storage_encrypted     = true

  db_name  = "mydb"
  username = "dbadmin"

  db_subnet_group_name   = "my-db-subnet-group"
  vpc_id                 = "vpc-12345678"

  # Security group configuration
  create_security_group = true
  security_group_ingress_with_source_security_group_id = [
    {
      rule                     = "postgresql-tcp"
      source_security_group_id = "sg-12345678"
      description              = "Allow PostgreSQL from application servers"
    }
  ]

  enabled_cloudwatch_logs_exports = ["postgresql", "upgrade"]
  create_cloudwatch_log_group     = true

  performance_insights_enabled          = true
  performance_insights_retention_period = 7

  create_monitoring_role = true
  monitoring_interval    = 60
  monitoring_role_name   = "my-database-monitoring"

  parameters = [
    {
      name  = "rds.force_ssl"
      value = "1"
    }
  ]

  tags = {
    Environment = "prod"
  }
}
```

## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.7.5 |
| <a name="requirement_aws"></a> [aws](#requirement\_aws) | >= 4.0.0 |
| <a name="requirement_random"></a> [random](#requirement\_random) | >= 3.0.0 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_aws"></a> [aws](#provider\_aws) | >= 4.0.0 |
| <a name="provider_random"></a> [random](#provider\_random) | >= 3.0.0 |

## Resources

| Name | Type |
|------|------|
| [aws_db_instance.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/db_instance) | resource |
| [aws_db_parameter_group.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/db_parameter_group) | resource |
| [aws_db_option_group.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/db_option_group) | resource |
| [module.security_group](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/security_group) | module |
| [module.cloudwatch_log_group](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/cloudwatch_log_group) | module |
| [aws_iam_role.monitoring](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_role) | resource |
| [random_password.master_password](https://registry.terraform.io/providers/hashicorp/random/latest/docs/resources/password) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_identifier"></a> [identifier](#input\_identifier) | Identifier for the RDS instance | `string` | n/a | yes |
| <a name="input_engine"></a> [engine](#input\_engine) | Database engine type | `string` | n/a | yes |
| <a name="input_engine_version"></a> [engine\_version](#input\_engine\_version) | Database engine version | `string` | n/a | yes |
| <a name="input_family"></a> [family](#input\_family) | DB parameter group family | `string` | n/a | yes |
| <a name="input_major_engine_version"></a> [major\_engine\_version](#input\_major\_engine\_version) | Major engine version | `string` | n/a | yes |
| <a name="input_instance_class"></a> [instance\_class](#input\_instance\_class) | Instance class for the RDS instance | `string` | n/a | yes |
| <a name="input_db_subnet_group_name"></a> [db\_subnet\_group\_name](#input\_db\_subnet\_group\_name) | Name of the DB subnet group | `string` | n/a | yes |
| <a name="input_create_random_password"></a> [create\_random\_password](#input\_create\_random\_password) | Whether to create a random password for the master user | `bool` | `true` | no |
| <a name="input_password"></a> [password](#input\_password) | Password for the master user | `string` | `null` | no |
| <a name="input_allocated_storage"></a> [allocated\_storage](#input\_allocated\_storage) | Allocated storage in GB | `number` | `20` | no |
| <a name="input_storage_encrypted"></a> [storage\_encrypted](#input\_storage\_encrypted) | Whether to encrypt storage | `bool` | `true` | no |
| <a name="input_db_name"></a> [db\_name](#input\_db\_name) | Name of the database | `string` | `null` | no |
| <a name="input_username"></a> [username](#input\_username) | Master username | `string` | `"admin"` | no |
| <a name="input_create_security_group"></a> [create\_security\_group](#input\_create\_security\_group) | Whether to create a security group | `bool` | `true` | no |
| <a name="input_vpc_id"></a> [vpc\_id](#input\_vpc\_id) | VPC ID (required if create_security_group is true) | `string` | `null` | no |
| <a name="input_vpc_security_group_ids"></a> [vpc\_security\_group\_ids](#input\_vpc\_security\_group\_ids) | List of VPC security group IDs | `list(string)` | `[]` | no |
| <a name="input_security_group_ingress_rules"></a> [security\_group\_ingress\_rules](#input\_security\_group\_ingress\_rules) | List of predefined ingress rules to create by name (e.g., ['postgresql-tcp', 'mysql-tcp']) | `list(string)` | `[]` | no |
| <a name="input_security_group_ingress_cidr_blocks"></a> [security\_group\_ingress\_cidr\_blocks](#input\_security\_group\_ingress\_cidr\_blocks) | List of IPv4 CIDR ranges to use on all ingress rules | `list(string)` | `[]` | no |
| <a name="input_security_group_ingress_with_cidr_blocks"></a> [security\_group\_ingress\_with\_cidr\_blocks](#input\_security\_group\_ingress\_with\_cidr\_blocks) | List of ingress rules to create where 'cidr_blocks' is used | `list(object)` | `[]` | no |
| <a name="input_security_group_ingress_with_source_security_group_id"></a> [security\_group\_ingress\_with\_source\_security\_group\_id](#input\_security\_group\_ingress\_with\_source\_security\_group\_id) | List of ingress rules to create where 'source_security_group_id' is used | `list(object)` | `[]` | no |
| <a name="input_performance_insights_enabled"></a> [performance\_insights\_enabled](#input\_performance\_insights\_enabled) | Whether to enable Performance Insights | `bool` | `false` | no |
| <a name="input_deletion_protection"></a> [deletion\_protection](#input\_deletion\_protection) | Whether to enable deletion protection | `bool` | `false` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_db_instance_id"></a> [db\_instance\_id](#output\_db\_instance\_id) | RDS instance ID |
| <a name="output_db_instance_endpoint"></a> [db\_instance\_endpoint](#output\_db\_instance\_endpoint) | RDS instance endpoint |
| <a name="output_db_instance_address"></a> [db\_instance\_address](#output\_db\_instance\_address) | RDS instance address |
| <a name="output_db_instance_password"></a> [db\_instance\_password](#output\_db\_instance\_password) | RDS instance master password (sensitive) |
| <a name="output_security_group_id"></a> [security\_group\_id](#output\_security\_group\_id) | Security group ID (if created) |
| <a name="output_replica_security_group_id"></a> [replica\_security\_group\_id](#output\_replica\_security\_group\_id) | Replica security group ID (if created) |
| <a name="output_replica_instance_ids"></a> [replica\_instance\_ids](#output\_replica\_instance\_ids) | Map of replica instance IDs |
| <a name="output_replica_instance_endpoints"></a> [replica\_instance\_endpoints](#output\_replica\_instance\_endpoints) | Map of replica instance endpoints |
| <a name="output_replica_instance_addresses"></a> [replica\_instance\_addresses](#output\_replica\_instance\_addresses) | Map of replica instance addresses |

## Examples

See the `examples/` directory for more usage examples.

