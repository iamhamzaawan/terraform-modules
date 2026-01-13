# VPC
resource "aws_vpc" "this" {
  count = local.create_count

  cidr_block           = var.cidr
  enable_dns_hostnames = var.enable_dns_hostnames
  enable_dns_support   = var.enable_dns_support

  tags = merge(
    var.tags,
    {
      Name = var.name
    }
  )
}

# Internet Gateway
resource "aws_internet_gateway" "this" {
  count = local.create_count > 0 && length(var.public_subnets) > 0 ? 1 : 0

  vpc_id = local.vpc_id

  tags = merge(
    var.tags,
    {
      Name = "${var.name}-igw"
    }
  )
}

# Public Subnets
resource "aws_subnet" "public" {
  count = local.create_count > 0 ? length(var.public_subnets) : 0

  vpc_id                  = local.vpc_id
  cidr_block              = var.public_subnets[count.index]
  availability_zone       = var.azs[count.index]
  map_public_ip_on_launch = var.map_public_ip_on_launch

  tags = merge(
    var.tags,
    var.public_subnet_tags,
    {
      Name = "${var.name}-public-${var.azs[count.index]}"
    }
  )
}

# Private Subnets
resource "aws_subnet" "private" {
  count = local.create_count > 0 ? length(var.private_subnets) : 0

  vpc_id            = local.vpc_id
  cidr_block        = var.private_subnets[count.index]
  availability_zone = var.azs[count.index]

  tags = merge(
    var.tags,
    var.private_subnet_tags,
    {
      Name = "${var.name}-private-${var.azs[count.index]}"
    }
  )
}

# Database Subnets
resource "aws_subnet" "database" {
  count = local.create_count > 0 ? length(var.database_subnets) : 0

  vpc_id            = local.vpc_id
  cidr_block        = var.database_subnets[count.index]
  availability_zone = var.azs[count.index]

  tags = merge(
    var.tags,
    var.database_subnet_tags,
    {
      Name = "${var.name}-database-${var.azs[count.index]}"
    }
  )
}

# ElastiCache Subnets
resource "aws_subnet" "elasticache" {
  count = local.create_count > 0 ? length(var.elasticache_subnets) : 0

  vpc_id            = local.vpc_id
  cidr_block        = var.elasticache_subnets[count.index]
  availability_zone = var.azs[count.index]

  tags = merge(
    var.tags,
    var.elasticache_subnet_tags,
    {
      Name = "${var.name}-elasticache-${var.azs[count.index]}"
    }
  )
}

# Intra Subnets
resource "aws_subnet" "intra" {
  count = local.create_count > 0 ? length(var.intra_subnets) : 0

  vpc_id            = local.vpc_id
  cidr_block        = var.intra_subnets[count.index]
  availability_zone = var.azs[count.index]

  tags = merge(
    var.tags,
    var.intra_subnet_tags,
    {
      Name = "${var.name}-intra-${var.azs[count.index]}"
    }
  )
}

# Elastic IPs for NAT Gateways
resource "aws_eip" "nat" {
  count = local.create_count > 0 && var.enable_nat_gateway ? (var.single_nat_gateway ? 1 : length(var.private_subnets)) : 0

  domain = "vpc"

  tags = merge(
    var.tags,
    {
      Name = "${var.name}-nat-eip-${count.index + 1}"
    }
  )

  depends_on = [aws_internet_gateway.this]
}

# NAT Gateways
resource "aws_nat_gateway" "this" {
  count = local.create_count > 0 && var.enable_nat_gateway ? (var.single_nat_gateway ? 1 : length(var.private_subnets)) : 0

  allocation_id = aws_eip.nat[count.index].id
  subnet_id     = aws_subnet.public[var.single_nat_gateway ? 0 : count.index].id

  tags = merge(
    var.tags,
    {
      Name = "${var.name}-nat-${count.index + 1}"
    }
  )

  depends_on = [aws_internet_gateway.this]
}

# Route Table for Public Subnets
resource "aws_route_table" "public" {
  count = local.create_count > 0 && length(var.public_subnets) > 0 ? 1 : 0

  vpc_id = local.vpc_id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = local.internet_gateway_id
  }

  tags = merge(
    var.tags,
    {
      Name = "${var.name}-public"
    }
  )
}

# Route Table Associations for Public Subnets
resource "aws_route_table_association" "public" {
  count = local.create_count > 0 ? length(var.public_subnets) : 0

  subnet_id      = aws_subnet.public[count.index].id
  route_table_id = aws_route_table.public[0].id
}

# Route Tables for Private Subnets
resource "aws_route_table" "private" {
  count = local.create_count > 0 && var.enable_nat_gateway ? length(var.private_subnets) : 0

  vpc_id = local.vpc_id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.this[var.single_nat_gateway ? 0 : count.index].id
  }

  tags = merge(
    var.tags,
    {
      Name = "${var.name}-private-${var.azs[count.index]}"
    }
  )
}

# Route Table Associations for Private Subnets
resource "aws_route_table_association" "private" {
  count = local.create_count > 0 && var.enable_nat_gateway ? length(var.private_subnets) : 0

  subnet_id      = aws_subnet.private[count.index].id
  route_table_id = aws_route_table.private[count.index].id
}

# Database Subnet Group
resource "aws_db_subnet_group" "database" {
  count = local.create_count > 0 && var.create_database_subnet_group && length(var.database_subnets) > 0 ? 1 : 0

  name       = "${var.name}-database"
  subnet_ids = aws_subnet.database[*].id

  tags = merge(
    var.tags,
    {
      Name = "${var.name}-database"
    }
  )
}

# ElastiCache Subnet Group
resource "aws_elasticache_subnet_group" "this" {
  count = local.create_count > 0 && var.create_elasticache_subnet_group && length(var.elasticache_subnets) > 0 ? 1 : 0

  name       = "${var.name}-elasticache"
  subnet_ids = aws_subnet.elasticache[*].id

  tags = merge(
    var.tags,
    {
      Name = "${var.name}-elasticache"
    }
  )
}

# Redshift Subnet Group
resource "aws_redshift_subnet_group" "this" {
  count = local.create_count > 0 && var.create_redshift_subnet_group && length(var.database_subnets) > 0 ? 1 : 0

  name       = "${var.name}-redshift"
  subnet_ids = aws_subnet.database[*].id

  tags = merge(
    var.tags,
    {
      Name = "${var.name}-redshift"
    }
  )
}

