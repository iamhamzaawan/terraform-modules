# VPC Peering Module

This module manages AWS VPC peering connections, supporting both requester and accepter sides.

## Features

- Create VPC peering connections (requester side)
- Accept VPC peering connections (accepter side)
- Automatic route table configuration
- DNS resolution configuration
- Cross-region and cross-account support

## Usage

### Requester Side

```hcl
module "vpc_peering_requester" {
  source = "git::https://github.com/your-org/terraform-modules.git//aws/vpc-peering?ref=vpc-peering/v1.0.0"

  peering_type  = "requester"
  vpc_id        = module.vpc.vpc_id
  peer_vpc_id   = "vpc-12345678"
  peer_owner_id = "123456789012"
  peer_region   = "us-east-1" # Optional, defaults to current region

  peering_subnet  = "10.1.0.0/16"
  route_table_ids = [module.vpc.private_route_table_ids[0]]

  name      = "peering-main-to-peer"
  peer_name = "peer-vpc"

  tags = {
    Environment = "production"
  }
}
```

### Accepter Side

```hcl
module "vpc_peering_accepter" {
  source = "git::https://github.com/your-org/terraform-modules.git//aws/vpc-peering?ref=vpc-peering/v1.0.0"

  peering_type         = "accepter"
  peering_connection_id = "pcx-12345678"
  auto_accept          = true

  peering_subnet  = "10.0.0.0/16"
  route_table_ids = [module.vpc.private_route_table_ids[0]]

  allow_remote_vpc_dns_resolution = true

  name      = "peering-peer-to-main"
  peer_name = "main-vpc"

  tags = {
    Environment = "production"
  }
}
```

### Same Region Peering

```hcl
module "vpc_peering" {
  source = "git::https://github.com/your-org/terraform-modules.git//aws/vpc-peering?ref=vpc-peering/v1.0.0"

  peering_type  = "requester"
  vpc_id        = module.vpc.vpc_id
  peer_vpc_id   = "vpc-12345678"
  peer_owner_id = "123456789012"
  # peer_region not needed for same region

  peering_subnet  = "10.1.0.0/16"
  route_table_ids = module.vpc.private_route_table_ids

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
| [aws_vpc_peering_connection.requester](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/vpc_peering_connection) | resource |
| [aws_vpc_peering_connection_accepter.accepter](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/vpc_peering_connection_accepter) | resource |
| [aws_vpc_peering_connection_options.accepter](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/vpc_peering_connection_options) | resource |
| [aws_route.requester](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/route) | resource |
| [aws_route.accepter](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/route) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_peering_type"></a> [peering_type](#input\_peering_type) | Type of peering connection (requester or accepter) | `string` | n/a | yes |
| <a name="input_vpc_id"></a> [vpc_id](#input\_vpc_id) | VPC ID of the requester | `string` | `null` | no |
| <a name="input_peer_vpc_id"></a> [peer_vpc_id](#input\_peer_vpc_id) | VPC ID of the peer | `string` | `null` | no |
| <a name="input_peering_connection_id"></a> [peering_connection_id](#input\_peering_connection_id) | VPC peering connection ID (for accepter) | `string` | `null` | no |
| <a name="input_peering_subnet"></a> [peering_subnet](#input\_peering_subnet) | CIDR block of the peer VPC subnet | `string` | `null` | no |
| <a name="input_route_table_ids"></a> [route_table_ids](#input\_route_table_ids) | List of route table IDs to add routes to | `list(string)` | `[]` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | Map of tags to assign to resources | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_peering_connection_id"></a> [peering_connection_id](#output\_peering_connection_id) | VPC peering connection ID |
| <a name="output_peering_connection_status"></a> [peering_connection_status](#output\_peering_connection_status) | Status of the VPC peering connection |
