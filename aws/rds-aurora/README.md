# RDS Aurora Module

This module creates an AWS RDS Aurora cluster with configurable instances, Serverless v2 support, and monitoring.

## Features

- Create Aurora clusters (PostgreSQL, MySQL, or Aurora)
- Aurora Serverless v2 scaling configuration
- Multiple cluster instances
- Storage encryption with KMS
- Automated backups with configurable retention
- CloudWatch Logs integration
- Performance Insights
- Enhanced monitoring with IAM role
- DB cluster and instance parameter groups
- Tagging support

## Usage

### Basic Example

```hcl
module "aurora" {
  source = "git::https://github.com/your-org/terraform-modules.git//modules/rds-aurora?ref=rds-aurora/v1.0.0"

  name           = "my-aurora-cluster"
  engine         = "aurora-postgresql"
  engine_version = "14.17"

  instance_class = "db.r6g.large"
  instances = {
    one = {}
    two = {}
  }

  availability_zones = ["us-east-1a", "us-east-1b", "us-east-1c"]

  vpc_id               = "vpc-12345678"
  db_subnet_group_name = "my-db-subnet-group"

  database_name   = "mydb"
  master_username = "dbadmin"
  port            = 5432

  storage_encrypted = true
  backup_retention_period = 7

  tags = {
    Environment = "dev"
    Project     = "my-project"
  }
}
```

### With Serverless v2

```hcl
module "aurora" {
  source = "git::https://github.com/your-org/terraform-modules.git//modules/rds-aurora?ref=rds-aurora/v1.0.0"

  name           = "my-aurora-cluster"
  engine         = "aurora-postgresql"
  engine_version = "14.17"

  serverlessv2_scaling_configuration = {
    max_capacity = 8.0
    min_capacity = 0.5
  }

  instance_class = "db.serverless"
  instances = {
    rw = {}
  }

  availability_zones = ["us-east-1a", "us-east-1b", "us-east-1c"]

  vpc_id               = "vpc-12345678"
  db_subnet_group_name = "my-db-subnet-group"

  # Security group configuration
  create_security_group = true
  security_group_ingress_with_source_security_group_id = [
    {
      rule                     = "postgresql-tcp"
      source_security_group_id = "sg-12345678"
      description              = "Allow PostgreSQL from application servers"
    }
  ]

  database_name   = "mydb"
  master_username = "dbadmin"

  enabled_cloudwatch_logs_exports = ["postgresql"]
  create_cloudwatch_log_group     = true

  performance_insights_enabled          = true
  performance_insights_retention_period = 7

  create_monitoring_role = true
  monitoring_interval    = 60

  deletion_protection = true
  skip_final_snapshot = false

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
| [aws_rds_cluster.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/rds_cluster) | resource |
| [aws_rds_cluster_instance.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/rds_cluster_instance) | resource |
| [module.security_group](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/security_group) | module |
| [module.cloudwatch_log_group](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/cloudwatch_log_group) | module |
| [aws_iam_role.monitoring](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/iam_role) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_name"></a> [name](#input\_name) | Name of the Aurora cluster | `string` | n/a | yes |
| <a name="input_engine"></a> [engine](#input\_engine) | Aurora engine type | `string` | n/a | yes |
| <a name="input_engine_version"></a> [engine\_version](#input\_engine\_version) | Aurora engine version | `string` | n/a | yes |
| <a name="input_instance_class"></a> [instance\_class](#input\_instance\_class) | Instance class for Aurora instances | `string` | n/a | yes |
| <a name="input_availability_zones"></a> [availability\_zones](#input\_availability\_zones) | List of availability zones | `list(string)` | n/a | yes |
| <a name="input_vpc_id"></a> [vpc\_id](#input\_vpc\_id) | VPC ID | `string` | n/a | yes |
| <a name="input_db_subnet_group_name"></a> [db\_subnet\_group\_name](#input\_db\_subnet\_group\_name) | Name of the DB subnet group | `string` | n/a | yes |
| <a name="input_serverlessv2_scaling_configuration"></a> [serverlessv2\_scaling\_configuration](#input\_serverlessv2\_scaling\_configuration) | Serverless v2 scaling configuration | `object` | `null` | no |
| <a name="input_instances"></a> [instances](#input\_instances) | Map of Aurora instance configurations | `map(object)` | `{}` | no |
| <a name="input_database_name"></a> [database\_name](#input\_database\_name) | Name of the database | `string` | `null` | no |
| <a name="input_master_username"></a> [master\_username](#input\_master\_username) | Master username | `string` | `"admin"` | no |
| <a name="input_storage_encrypted"></a> [storage\_encrypted](#input\_storage\_encrypted) | Whether to encrypt storage | `bool` | `true` | no |
| <a name="input_backup_retention_period"></a> [backup\_retention\_period](#input\_backup\_retention\_period) | Backup retention period in days | `number` | `7` | no |
| <a name="input_performance_insights_enabled"></a> [performance\_insights\_enabled](#input\_performance\_insights\_enabled) | Whether to enable Performance Insights | `bool` | `false` | no |
| <a name="input_deletion_protection"></a> [deletion\_protection](#input\_deletion\_protection) | Whether to enable deletion protection | `bool` | `false` | no |
| <a name="input_create_security_group"></a> [create\_security\_group](#input\_create\_security\_group) | Whether to create a security group | `bool` | `true` | no |
| <a name="input_vpc_security_group_ids"></a> [vpc\_security\_group\_ids](#input\_vpc\_security\_group\_ids) | List of VPC security group IDs | `list(string)` | `[]` | no |
| <a name="input_security_group_ingress_rules"></a> [security\_group\_ingress\_rules](#input\_security\_group\_ingress\_rules) | List of predefined ingress rules to create by name (e.g., ['postgresql-tcp', 'mysql-tcp']) | `list(string)` | `[]` | no |
| <a name="input_security_group_ingress_cidr_blocks"></a> [security\_group\_ingress\_cidr\_blocks](#input\_security\_group\_ingress\_cidr\_blocks) | List of IPv4 CIDR ranges to use on all ingress rules | `list(string)` | `[]` | no |
| <a name="input_security_group_ingress_with_cidr_blocks"></a> [security\_group\_ingress\_with\_cidr\_blocks](#input\_security\_group\_ingress\_with\_cidr\_blocks) | List of ingress rules to create where 'cidr_blocks' is used | `list(object)` | `[]` | no |
| <a name="input_security_group_ingress_with_source_security_group_id"></a> [security\_group\_ingress\_with\_source\_security\_group\_id](#input\_security\_group\_ingress\_with\_source\_security\_group\_id) | List of ingress rules to create where 'source_security_group_id' is used | `list(object)` | `[]` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_cluster_id"></a> [cluster\_id](#output\_cluster\_id) | Aurora cluster ID |
| <a name="output_cluster_endpoint"></a> [cluster\_endpoint](#output\_cluster\_endpoint) | Aurora cluster endpoint |
| <a name="output_cluster_reader_endpoint"></a> [cluster\_reader\_endpoint](#output\_cluster\_reader\_endpoint) | Aurora cluster reader endpoint |
| <a name="output_cluster_instance_endpoints"></a> [cluster\_instance\_endpoints](#output\_cluster\_instance\_endpoints) | Map of Aurora instance endpoints |
| <a name="output_security_group_id"></a> [security\_group\_id](#output\_security\_group\_id) | Security group ID (if created) |

## Examples

See the `examples/` directory for more usage examples.

