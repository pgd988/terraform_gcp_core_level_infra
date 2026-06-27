output "consumed_vpc_id" {
  description = "The Core VPC ID retrieved from Google Secret Manager."
  value       = local.vpc_id
  sensitive   = true
}

output "consumed_private_subnet_id" {
  description = "The Core Private Subnet ID retrieved from Google Secret Manager."
  value       = local.private_subnet_id
  sensitive   = true
}
