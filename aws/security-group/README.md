# Security Group Module

This module creates an AWS Security Group with configurable ingress and egress rules supporting both predefined rules and custom rules.

## Features

- Create security groups with configurable rules
- Predefined rules for common services (HTTP, HTTPS, PostgreSQL, MySQL, MSSQL, Redis, SSH, etc.)
- Custom ingress/egress rules with CIDR blocks
- Custom ingress/egress rules with source security groups
- Support for name prefix
- Tagging support

## Usage

### Basic Example with Predefined Rules

```hcl
module "security_group" {
  source = "git::https://github.com/your-org/terraform-modules.git//modules/security-group?ref=security-group/v1.0.0"

  name   = "my-app-sg"
  vpc_id = "vpc-12345678"

  ingress_rules       = ["https-443-tcp"]
  ingress_cidr_blocks = ["10.0.0.0/8"]
  egress_rules        = ["all-all"]

  tags = {
    Environment = "dev"
    Project     = "my-project"
  }
}
```

### With Source Security Groups

```hcl
module "database_sg" {
  source = "git::https://github.com/your-org/terraform-modules.git//modules/security-group?ref=security-group/v1.0.0"

  name   = "database-sg"
  vpc_id = "vpc-12345678"

  ingress_with_source_security_group_id = [
    {
      rule                     = "postgresql-tcp"
      source_security_group_id = "sg-12345678"
      description              = "Allow PostgreSQL from app servers"
    }
  ]

  egress_rules = ["all-all"]

  tags = {
    Environment = "prod"
  }
}
```

### With Custom Rules

```hcl
module "security_group" {
  source = "git::https://github.com/your-org/terraform-modules.git//modules/security-group?ref=security-group/v1.0.0"

  name   = "custom-app-sg"
  vpc_id = "vpc-12345678"

  ingress_with_cidr_blocks = [
    {
      from_port   = 8080
      to_port     = 8080
      protocol    = "tcp"
      description = "Custom application port"
      cidr_blocks = "10.0.0.0/8,172.16.0.0/12"
    }
  ]

  egress_rules = ["all-all"]

  tags = {
    Environment = "prod"
  }
}
```

## Predefined Rules

The module supports the following predefined rules:

- `all-all` - All traffic (0-65535, all protocols)
- `all-tcp` - All TCP traffic (0-65535, tcp)
- `all-udp` - All UDP traffic (0-65535, udp)
- `http-80-tcp` - HTTP (80, tcp)
- `https-443-tcp` - HTTPS (443, tcp)
- `postgresql-tcp` - PostgreSQL (5432, tcp)
- `mysql-tcp` - MySQL (3306, tcp)
- `mssql-tcp` - MSSQL (1433, tcp)
- `redis-tcp` - Redis (6379, tcp)
- `ssh-tcp` - SSH (22, tcp)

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
| [aws_security_group.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/security_group) | resource |
| [aws_security_group_rule.ingress_rules_with_cidr](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/security_group_rule) | resource |
| [aws_security_group_rule.ingress_with_custom_cidr_blocks](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/security_group_rule) | resource |
| [aws_security_group_rule.ingress_with_source_security_group_id](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/security_group_rule) | resource |
| [aws_security_group_rule.egress_rules_with_cidr](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/security_group_rule) | resource |
| [aws_security_group_rule.egress_rules](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/security_group_rule) | resource |
| [aws_security_group_rule.egress_with_custom_cidr_blocks](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/security_group_rule) | resource |
| [aws_security_group_rule.egress_with_source_security_group_id](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/security_group_rule) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_create"></a> [create](#input\_create) | Whether to create the security group | `bool` | `true` | no |
| <a name="input_name"></a> [name](#input\_name) | Name of the security group | `string` | n/a | yes |
| <a name="input_name_prefix"></a> [name\_prefix](#input\_name\_prefix) | Creates a unique name beginning with the specified prefix | `string` | `null` | no |
| <a name="input_description"></a> [description](#input\_description) | Description of the security group | `string` | `"Security group managed by Terraform"` | no |
| <a name="input_vpc_id"></a> [vpc\_id](#input\_vpc\_id) | ID of the VPC where to create the security group | `string` | n/a | yes |
| <a name="input_revoke_rules_on_delete"></a> [revoke\_rules\_on\_delete](#input\_revoke\_rules\_on\_delete) | Instruct Terraform to revoke all of the Security Groups attached ingress and egress rules before deleting the rule itself | `bool` | `false` | no |
| <a name="input_ingress_rules"></a> [ingress\_rules](#input\_ingress\_rules) | List of predefined ingress rules to create by name | `list(string)` | `[]` | no |
| <a name="input_ingress_cidr_blocks"></a> [ingress\_cidr\_blocks](#input\_ingress\_cidr\_blocks) | List of IPv4 CIDR ranges to use on all ingress rules | `list(string)` | `[]` | no |
| <a name="input_ingress_with_cidr_blocks"></a> [ingress\_with\_cidr\_blocks](#input\_ingress\_with\_cidr\_blocks) | List of ingress rules to create where 'cidr_blocks' is used | `list(object)` | `[]` | no |
| <a name="input_ingress_with_source_security_group_id"></a> [ingress\_with\_source\_security\_group\_id](#input\_ingress\_with\_source\_security\_group\_id) | List of ingress rules to create where 'source_security_group_id' is used | `list(object)` | `[]` | no |
| <a name="input_egress_rules"></a> [egress\_rules](#input\_egress\_rules) | List of predefined egress rules to create by name | `list(string)` | `[]` | no |
| <a name="input_egress_cidr_blocks"></a> [egress\_cidr\_blocks](#input\_egress\_cidr\_blocks) | List of IPv4 CIDR ranges to use on all egress rules | `list(string)` | `[]` | no |
| <a name="input_egress_with_cidr_blocks"></a> [egress\_with\_cidr\_blocks](#input\_egress\_with\_cidr\_blocks) | List of egress rules to create where 'cidr_blocks' is used | `list(object)` | `[]` | no |
| <a name="input_egress_with_source_security_group_id"></a> [egress\_with\_source\_security\_group\_id](#input\_egress\_with\_source\_security\_group\_id) | List of egress rules to create where 'source_security_group_id' is used | `list(object)` | `[]` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | Map of tags to assign to the security group | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_security_group_id"></a> [security\_group\_id](#output\_security\_group\_id) | ID of the security group |
| <a name="output_security_group_arn"></a> [security\_group\_arn](#output\_security\_group\_arn) | ARN of the security group |
| <a name="output_security_group_vpc_id"></a> [security\_group\_vpc\_id](#output\_security\_group\_vpc\_id) | VPC ID of the security group |
| <a name="output_security_group_owner_id"></a> [security\_group\_owner\_id](#output\_security\_group\_owner\_id) | Owner ID of the security group |
| <a name="output_security_group_name"></a> [security\_group\_name](#output\_security\_group\_name) | Name of the security group |

## Examples

See the `examples/` directory for more usage examples.

