output "cluster_arn" {
  description = "MSK cluster ARN"
  value       = var.create ? aws_msk_cluster.this[0].arn : null
}

output "cluster_name" {
  description = "MSK cluster name"
  value       = var.create ? aws_msk_cluster.this[0].cluster_name : null
}

output "bootstrap_brokers" {
  description = "Plaintext connection host:port pairs"
  value       = var.create ? aws_msk_cluster.this[0].bootstrap_brokers : null
}

output "bootstrap_brokers_tls" {
  description = "TLS connection host:port pairs"
  value       = var.create ? aws_msk_cluster.this[0].bootstrap_brokers_tls : null
}

output "bootstrap_brokers_sasl_iam" {
  description = "SASL IAM connection host:port pairs"
  value       = var.create ? aws_msk_cluster.this[0].bootstrap_brokers_sasl_iam : null
}

output "bootstrap_brokers_sasl_scram" {
  description = "SASL SCRAM connection host:port pairs"
  value       = var.create ? aws_msk_cluster.this[0].bootstrap_brokers_sasl_scram : null
}

output "zookeeper_connect_string" {
  description = "Zookeeper connection string"
  value       = var.create ? aws_msk_cluster.this[0].zookeeper_connect_string : null
}

output "current_version" {
  description = "Current version of MSK cluster"
  value       = var.create ? aws_msk_cluster.this[0].current_version : null
}
