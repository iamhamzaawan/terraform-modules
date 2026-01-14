module "vpc_peering_accepter" {
  source = "../../"

  peering_type         = "accepter"
  peering_connection_id = "pcx-12345678"
  auto_accept          = true

  peering_subnet  = "10.0.0.0/16"
  route_table_ids = ["rtb-12345678"]

  allow_remote_vpc_dns_resolution = true

  name      = "peering-peer-to-main"
  peer_name = "main-vpc"

  tags = {
    Environment = "production"
  }
}
