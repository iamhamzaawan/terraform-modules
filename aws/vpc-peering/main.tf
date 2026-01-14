data "aws_region" "current" {}

# VPC Peering Connection (Requester)
resource "aws_vpc_peering_connection" "requester" {
  count = local.create_count > 0 && local.is_requester ? 1 : 0

  vpc_id        = var.vpc_id
  peer_vpc_id   = var.peer_vpc_id
  peer_owner_id = var.peer_owner_id
  peer_region   = var.peer_region != null ? var.peer_region : data.aws_region.current.name
  auto_accept   = var.peer_region == data.aws_region.current.name

  tags = merge(
    var.tags,
    {
      Name        = var.name != null ? var.name : "peering-${var.vpc_id}-${var.peer_vpc_id}"
      Side        = "Requester"
      PeerNetwork = var.peer_name != null ? var.peer_name : "peer"
    }
  )
}

# VPC Peering Connection Accepter
resource "aws_vpc_peering_connection_accepter" "accepter" {
  count = local.create_count > 0 && local.is_accepter ? 1 : 0

  vpc_peering_connection_id = var.peering_connection_id
  auto_accept               = var.auto_accept

  tags = merge(
    var.tags,
    {
      Name        = var.name != null ? var.name : "peering-accepter-${var.peering_connection_id}"
      Side        = "Accepter"
      PeerNetwork = var.peer_name != null ? var.peer_name : "peer"
    }
  )
}

# VPC Peering Connection Options (Accepter)
resource "aws_vpc_peering_connection_options" "accepter" {
  count = local.create_count > 0 && local.is_accepter ? 1 : 0

  vpc_peering_connection_id = local.is_accepter ? (
    var.peering_connection_id
  ) : (
    aws_vpc_peering_connection.requester[0].id
  )

  accepter {
    allow_remote_vpc_dns_resolution = var.allow_remote_vpc_dns_resolution
  }
}

# Routes for Requester
resource "aws_route" "requester" {
  count = local.create_count > 0 && local.is_requester && var.peering_subnet != null && length(var.route_table_ids) > 0 ? length(var.route_table_ids) : 0

  route_table_id            = var.route_table_ids[count.index]
  destination_cidr_block    = var.peering_subnet
  vpc_peering_connection_id = aws_vpc_peering_connection.requester[0].id
}

# Routes for Accepter
resource "aws_route" "accepter" {
  count = local.create_count > 0 && local.is_accepter && var.peering_subnet != null && length(var.route_table_ids) > 0 ? length(var.route_table_ids) : 0

  route_table_id            = var.route_table_ids[count.index]
  destination_cidr_block    = var.peering_subnet
  vpc_peering_connection_id = var.peering_connection_id
}
