output "peering_connection_id" {
  description = "VPC peering connection ID"
  value       = var.create ? (local.is_requester ? aws_vpc_peering_connection.requester[0].id : (local.is_accepter ? var.peering_connection_id : null)) : null
}

output "peering_connection_status" {
  description = "Status of the VPC peering connection"
  value       = var.create && local.is_requester ? aws_vpc_peering_connection.requester[0].accept_status : (var.create && local.is_accepter ? aws_vpc_peering_connection_accepter.accepter[0].accept_status : null)
}

output "peering_connection_arn" {
  description = "ARN of the VPC peering connection"
  value       = var.create && local.is_requester ? aws_vpc_peering_connection.requester[0].arn : null
}
