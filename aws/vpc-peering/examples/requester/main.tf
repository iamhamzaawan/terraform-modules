module "vpc_peering_requester" {
  source = "../../"

  peering_type  = "requester"
  vpc_id        = "vpc-12345678"
  peer_vpc_id   = "vpc-87654321"
  peer_owner_id = "123456789012"

  peering_subnet  = "10.1.0.0/16"
  route_table_ids = ["rtb-12345678", "rtb-87654321"]

  name      = "peering-main-to-peer"
  peer_name = "peer-vpc"

  tags = {
    Environment = "production"
  }
}
