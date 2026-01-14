# Timestream Module

This module manages AWS Timestream for InfluxDB instances with security group support.

## Features

- Create Timestream InfluxDB instances
- Security group management (reusing security-group module)
- Support for single-AZ and multi-AZ deployments
- VPC configuration
- Storage type configuration

## Usage

### Basic Example

```hcl
resource "random_password" "timestream_password" {
  length  = 32
  special = false
}

module "timestream" {
  source = "git::https://github.com/your-org/terraform-modules.git//aws/timestream?ref=timestream/v1.0.0"

  name              = "my-timestream-db"
  db_instance_type  = "db.influxdb.medium"
  allocated_storage = 100
  deployment_type   = "SINGLE_AZ"
  bucket            = "my-timestream-bucket"
  organization      = "my-org"
  username          = "admin"
  password          = random_password.timestream_password.result

  vpc_security_group_ids = [module.security_group.security_group_id]
  vpc_subnet_ids         = module.vpc.database_subnet_ids

  tags = {
    Environment = "production"
  }
}
```

### Timestream with Security Group

```hcl
module "timestream" {
  source = "git::https://github.com/your-org/terraform-modules.git//aws/timestream?ref=timestream/v1.0.0"

  name              = "my-timestream-db"
  db_instance_type  = "db.influxdb.medium"
  allocated_storage = 100
  bucket            = "my-timestream-bucket"
  organization      = "my-org"
  password          = random_password.timestream_password.result

  create_security_group = true
  vpc_id                = module.vpc.vpc_id
  allowed_security_group_ids = [module.eks_node_group.security_group_id]

  vpc_subnet_ids = module.vpc.database_subnet_ids

  tags = {
    Environment = "production"
  }
}
```

### Multi-AZ Timestream

```hcl
module "timestream" {
  source = "git::https://github.com/your-org/terraform-modules.git//aws/timestream?ref=timestream/v1.0.0"

  name              = "my-timestream-db"
  db_instance_type  = "db.influxdb.large"
  allocated_storage = 200
  deployment_type   = "MULTI_AZ"
  db_storage_type   = "InfluxIOIncludedT2"
  bucket            = "my-timestream-bucket"
  organization      = "my-org"
  password          = random_password.timestream_password.result

  vpc_security_group_ids = [module.security_group.security_group_id]
  vpc_subnet_ids         = module.vpc.database_subnet_ids

  tags = {
    Environment = "production"
  }
}
```

## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.7.5 |
| <a name="requirement_aws"></a> [aws](#requirement\_aws) | >= 4.0.0 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_aws"></a> [aws](#provider\_aws) | >= 4.0.0 |

## Resources

| Name | Type |
|------|------|
| [aws_timestreaminfluxdb_db_instance.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/timestreaminfluxdb_db_instance) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_create"></a> [create](#input\_create) | Whether to create Timestream resources | `bool` | `true` | no |
| <a name="input_name"></a> [name](#input\_name) | Name of the Timestream InfluxDB instance | `string` | n/a | yes |
| <a name="input_db_instance_type"></a> [db_instance_type](#input\_db_instance_type) | Instance type for the Timestream InfluxDB instance | `string` | n/a | yes |
| <a name="input_allocated_storage"></a> [allocated_storage](#input\_allocated_storage) | Allocated storage in GB | `number` | n/a | yes |
| <a name="input_bucket"></a> [bucket](#input\_bucket) | S3 bucket name for Timestream | `string` | n/a | yes |
| <a name="input_organization"></a> [organization](#input\_organization) | Organization name | `string` | n/a | yes |
| <a name="input_password"></a> [password](#input\_password) | Password for the instance | `string` | n/a | yes |
| <a name="input_vpc_security_group_ids"></a> [vpc_security_group_ids](#input\_vpc_security_group_ids) | List of VPC security group IDs | `list(string)` | n/a | yes |
| <a name="input_vpc_subnet_ids"></a> [vpc_subnet_ids](#input\_vpc_subnet_ids) | List of VPC subnet IDs | `list(string)` | n/a | yes |
| <a name="input_tags"></a> [tags](#input\_tags) | Map of tags to assign to resources | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_db_instance_id"></a> [db_instance_id](#output\_db_instance_id) | Timestream InfluxDB instance ID |
| <a name="output_db_instance_arn"></a> [db_instance_arn](#output\_db_instance_arn) | Timestream InfluxDB instance ARN |
| <a name="output_db_instance_endpoint"></a> [db_instance_endpoint](#output\_db_instance_endpoint) | Timestream InfluxDB instance endpoint |
| <a name="output_security_group_id"></a> [security_group_id](#output\_security_group_id) | Security group ID (if created) |
