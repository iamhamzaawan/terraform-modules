locals {
  create_count = var.create ? 1 : 0
  vpc_id = var.create ? aws_vpc.this[0].id : null
  internet_gateway_id = var.create && length(var.public_subnets) > 0 ? try(aws_internet_gateway.this[0].id, null) : null
}

