output "vpc_id" {
  description = "ID of the VPC"
  value       = local.vpc_id
}

output "vpc_cidr_block" {
  description = "CIDR block of the VPC"
  value       = var.create ? aws_vpc.this[0].cidr_block : null
}

output "vpc_arn" {
  description = "ARN of the VPC"
  value       = var.create ? aws_vpc.this[0].arn : null
}

output "public_subnets" {
  description = "List of public subnet IDs"
  value       = var.create ? aws_subnet.public[*].id : []
}

output "private_subnets" {
  description = "List of private subnet IDs"
  value       = var.create ? aws_subnet.private[*].id : []
}

output "database_subnets" {
  description = "List of database subnet IDs"
  value       = var.create ? aws_subnet.database[*].id : []
}

output "elasticache_subnets" {
  description = "List of ElastiCache subnet IDs"
  value       = var.create ? aws_subnet.elasticache[*].id : []
}

output "intra_subnets" {
  description = "List of intra subnet IDs"
  value       = var.create ? aws_subnet.intra[*].id : []
}

output "internet_gateway_id" {
  description = "ID of the Internet Gateway"
  value       = local.internet_gateway_id
}

output "nat_gateway_ids" {
  description = "List of NAT Gateway IDs"
  value       = var.create && var.enable_nat_gateway ? aws_nat_gateway.this[*].id : []
}

output "nat_public_ips" {
  description = "List of public Elastic IPs created for AWS NAT Gateway"
  value       = var.create && var.enable_nat_gateway ? aws_eip.nat[*].public_ip : []
}

output "public_route_table_ids" {
  description = "List of public route table IDs"
  value       = var.create && length(var.public_subnets) > 0 ? [aws_route_table.public[0].id] : []
}

output "private_route_table_ids" {
  description = "List of private route table IDs"
  value       = var.create && var.enable_nat_gateway ? aws_route_table.private[*].id : []
}

output "database_subnet_group_id" {
  description = "ID of the database subnet group"
  value       = var.create && var.create_database_subnet_group && length(var.database_subnets) > 0 ? try(aws_db_subnet_group.database[0].id, null) : null
}

output "database_subnet_group_name" {
  description = "Name of the database subnet group"
  value       = var.create && var.create_database_subnet_group && length(var.database_subnets) > 0 ? try(aws_db_subnet_group.database[0].name, null) : null
}

output "elasticache_subnet_group_id" {
  description = "ID of the ElastiCache subnet group"
  value       = var.create && var.create_elasticache_subnet_group && length(var.elasticache_subnets) > 0 ? try(aws_elasticache_subnet_group.this[0].id, null) : null
}

output "elasticache_subnet_group_name" {
  description = "Name of the ElastiCache subnet group"
  value       = var.create && var.create_elasticache_subnet_group && length(var.elasticache_subnets) > 0 ? try(aws_elasticache_subnet_group.this[0].name, null) : null
}

output "redshift_subnet_group_id" {
  description = "ID of the Redshift subnet group"
  value       = var.create && var.create_redshift_subnet_group && length(var.database_subnets) > 0 ? try(aws_redshift_subnet_group.this[0].id, null) : null
}

output "redshift_subnet_group_name" {
  description = "Name of the Redshift subnet group"
  value       = var.create && var.create_redshift_subnet_group && length(var.database_subnets) > 0 ? try(aws_redshift_subnet_group.this[0].name, null) : null
}

