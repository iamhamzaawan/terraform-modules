# ElastiCache Redis Module

This module manages AWS ElastiCache Redis replication groups with support for encryption, automatic failover, and security groups.

## Features

- Create ElastiCache Redis replication groups
- Support for Redis and Valkey engines
- Automatic failover and Multi-AZ support
- Encryption at rest and in transit
- Parameter groups
- Security group management (reusing security-group module)
- Subnet groups
- Snapshot configuration
- Log delivery configuration

## Usage

### Basic Example

```hcl
module "redis" {
  source = "git::https://github.com/your-org/terraform-modules.git//aws/elasticache-redis?ref=elasticache-redis/v1.0.0"

  name      = "my-redis"
  node_type = "cache.t4g.small"
  subnet_ids = module.vpc.elasticache_subnet_ids
  vpc_id    = module.vpc.vpc_id

  allowed_security_group_ids = [module.eks_node_group.security_group_id]

  tags = {
    Environment = "production"
  }
}
```

### Redis with Automatic Failover

```hcl
module "redis" {
  source = "git::https://github.com/your-org/terraform-modules.git//aws/elasticache-redis?ref=elasticache-redis/v1.0.0"

  name      = "my-redis"
  node_type = "cache.m7g.large"
  subnet_ids = module.vpc.elasticache_subnet_ids
  vpc_id    = module.vpc.vpc_id

  automatic_failover_enabled = true
  multi_az_enabled          = true
  num_node_groups           = 1
  replicas_per_node_group   = 2

  allowed_security_group_ids = [module.eks_node_group.security_group_id]

  tags = {
    Environment = "production"
  }
}
```

### Redis with Auth Token and Encryption

```hcl
resource "random_password" "redis_password" {
  length  = 32
  special = true
}

module "redis" {
  source = "git::https://github.com/your-org/terraform-modules.git//aws/elasticache-redis?ref=elasticache-redis/v1.0.0"

  name      = "my-redis"
  node_type = "cache.t4g.small"
  subnet_ids = module.vpc.elasticache_subnet_ids
  vpc_id    = module.vpc.vpc_id

  auth_token                 = random_password.redis_password.result
  at_rest_encryption_enabled = true
  transit_encryption_enabled = true

  allowed_security_group_ids = [module.eks_node_group.security_group_id]

  tags = {
    Environment = "production"
  }
}
```

### Redis with Custom Parameters

```hcl
module "redis" {
  source = "git::https://github.com/your-org/terraform-modules.git//aws/elasticache-redis?ref=elasticache-redis/v1.0.0"

  name      = "my-redis"
  node_type = "cache.t4g.small"
  subnet_ids = module.vpc.elasticache_subnet_ids
  vpc_id    = module.vpc.vpc_id

  engine        = "redis"
  engine_version = "7.0"

  parameters = [
    {
      name  = "cluster-enabled"
      value = "no"
    },
    {
      name  = "maxmemory-policy"
      value = "allkeys-lru"
    }
  ]

  allowed_security_group_ids = [module.eks_node_group.security_group_id]

  tags = {
    Environment = "production"
  }
}
```

### Redis with Snapshots

```hcl
module "redis" {
  source = "git::https://github.com/your-org/terraform-modules.git//aws/elasticache-redis?ref=elasticache-redis/v1.0.0"

  name      = "my-redis"
  node_type = "cache.t4g.small"
  subnet_ids = module.vpc.elasticache_subnet_ids
  vpc_id    = module.vpc.vpc_id

  snapshot_retention_limit = 7
  snapshot_window          = "02:00-03:00"
  maintenance_window       = "sat:03:00-sat:05:00"

  allowed_security_group_ids = [module.eks_node_group.security_group_id]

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
| [aws_elasticache_subnet_group.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/elasticache_subnet_group) | resource |
| [aws_elasticache_parameter_group.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/elasticache_parameter_group) | resource |
| [aws_elasticache_replication_group.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/elasticache_replication_group) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_create"></a> [create](#input\_create) | Whether to create ElastiCache Redis resources | `bool` | `true` | no |
| <a name="input_name"></a> [name](#input\_name) | Name of the ElastiCache replication group | `string` | n/a | yes |
| <a name="input_node_type"></a> [node_type](#input\_node_type) | Instance type for cache nodes | `string` | n/a | yes |
| <a name="input_subnet_ids"></a> [subnet_ids](#input\_subnet_ids) | List of subnet IDs for the cache subnet group | `list(string)` | n/a | yes |
| <a name="input_vpc_id"></a> [vpc_id](#input\_vpc_id) | VPC ID | `string` | n/a | yes |
| <a name="input_description"></a> [description](#input\_description) | Description of the replication group | `string` | `null` | no |
| <a name="input_engine"></a> [engine](#input\_engine) | Engine type (redis or valkey) | `string` | `"redis"` | no |
| <a name="input_engine_version"></a> [engine_version](#input\_engine_version) | Engine version | `string` | `"7.0"` | no |
| <a name="input_port"></a> [port](#input\_port) | Port number on which the cache accepts connections | `number` | `6379` | no |
| <a name="input_parameters"></a> [parameters](#input\_parameters) | List of parameters to apply to the parameter group | `list(object)` | `[]` | no |
| <a name="input_create_security_group"></a> [create_security_group](#input\_create_security_group) | Whether to create a security group | `bool` | `true` | no |
| <a name="input_allowed_security_group_ids"></a> [allowed_security_group_ids](#input\_allowed_security_group_ids) | List of security group IDs allowed to access the cache | `list(string)` | `[]` | no |
| <a name="input_allowed_cidr_blocks"></a> [allowed_cidr_blocks](#input\_allowed_cidr_blocks) | List of CIDR blocks allowed to access the cache | `list(string)` | `[]` | no |
| <a name="input_at_rest_encryption_enabled"></a> [at_rest_encryption_enabled](#input\_at_rest_encryption_enabled) | Whether to enable encryption at rest | `bool` | `true` | no |
| <a name="input_transit_encryption_enabled"></a> [transit_encryption_enabled](#input\_transit_encryption_enabled) | Whether to enable encryption in transit | `bool` | `false` | no |
| <a name="input_auth_token"></a> [auth_token](#input\_auth_token) | Password used to access the Redis instance | `string` | `null` | no |
| <a name="input_automatic_failover_enabled"></a> [automatic_failover_enabled](#input\_automatic_failover_enabled) | Whether to enable automatic failover | `bool` | `false` | no |
| <a name="input_multi_az_enabled"></a> [multi_az_enabled](#input\_multi_az_enabled) | Whether to enable Multi-AZ | `bool` | `false` | no |
| <a name="input_num_node_groups"></a> [num_node_groups](#input\_num_node_groups) | Number of node groups (shards) for the replication group | `number` | `1` | no |
| <a name="input_replicas_per_node_group"></a> [replicas_per_node_group](#input\_replicas_per_node_group) | Number of replica nodes in each node group | `number` | `0` | no |
| <a name="input_snapshot_retention_limit"></a> [snapshot_retention_limit](#input\_snapshot_retention_limit) | Number of days for which ElastiCache will retain automatic cache cluster snapshots | `number` | `0` | no |
| <a name="input_snapshot_window"></a> [snapshot_window](#input\_snapshot_window) | Daily time range during which ElastiCache will begin taking a daily snapshot | `string` | `null` | no |
| <a name="input_maintenance_window"></a> [maintenance_window](#input\_maintenance_window) | Weekly time range during which system maintenance can occur | `string` | `null` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | Map of tags to assign to resources | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_replication_group_id"></a> [replication_group_id](#output\_replication_group_id) | ElastiCache replication group ID |
| <a name="output_replication_group_arn"></a> [replication_group_arn](#output\_replication_group_arn) | ElastiCache replication group ARN |
| <a name="output_primary_endpoint_address"></a> [primary_endpoint_address](#output\_primary_endpoint_address) | Primary endpoint address |
| <a name="output_reader_endpoint_address"></a> [reader_endpoint_address](#output\_reader_endpoint_address) | Reader endpoint address |
| <a name="output_port"></a> [port](#output\_port) | Port number |
| <a name="output_security_group_id"></a> [security_group_id](#output\_security_group_id) | Security group ID (if created) |
