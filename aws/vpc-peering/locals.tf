locals {
  create_count = var.create ? 1 : 0
  is_requester = var.peering_type == "requester"
  is_accepter  = var.peering_type == "accepter"
}
