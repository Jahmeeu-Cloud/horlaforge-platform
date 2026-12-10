# ---------------------------------------------------------
# HorlaForge Development - Shared Infrastructure Outputs
# ---------------------------------------------------------

output "shared_vpc_id" {
  description = "VPC ID retrieved from the shared environment."
  value       = data.terraform_remote_state.shared.outputs.vpc_id
}

output "shared_public_subnet_ids" {
  description = "Public subnet IDs retrieved from the shared environment."
  value       = data.terraform_remote_state.shared.outputs.public_subnet_ids
}

output "shared_private_subnet_ids" {
  description = "Private subnet IDs retrieved from the shared environment."
  value       = data.terraform_remote_state.shared.outputs.private_subnet_ids
}
