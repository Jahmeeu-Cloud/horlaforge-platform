# ---------------------------------------------------------
# HorlaForge Shared Networking Outputs
# ---------------------------------------------------------

output "vpc_id" {
  description = "ID of the shared HorlaForge VPC."
  value       = module.networking.vpc_id
}

output "vpc_cidr" {
  description = "CIDR block of the shared HorlaForge VPC."
  value       = module.networking.vpc_cidr
}

output "public_subnet_ids" {
  description = "IDs of the two public subnets."
  value       = module.networking.public_subnet_ids
}

output "private_subnet_ids" {
  description = "IDs of the two private subnets."
  value       = module.networking.private_subnet_ids
}

output "internet_gateway_id" {
  description = "ID of the shared Internet Gateway."
  value       = module.networking.internet_gateway_id
}

output "nat_gateway_id" {
  description = "ID of the shared NAT Gateway."
  value       = module.networking.nat_gateway_id
}

output "public_route_table_id" {
  description = "ID of the shared public route table."
  value       = module.networking.public_route_table_id
}

output "private_route_table_ids" {
  description = "IDs of the two private route tables."
  value       = module.networking.private_route_table_ids
}
