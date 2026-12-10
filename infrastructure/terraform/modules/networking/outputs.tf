# ---------------------------------------------------------
# VPC Outputs
# ---------------------------------------------------------

output "vpc_id" {
  description = "ID of the HorlaForge VPC."
  value       = aws_vpc.this.id
}

output "vpc_cidr" {
  description = "IPv4 CIDR block of the HorlaForge VPC."
  value       = aws_vpc.this.cidr_block
}

# ---------------------------------------------------------
# Subnet Outputs
# ---------------------------------------------------------

output "public_subnet_ids" {
  description = "IDs of the two public subnets."
  value       = aws_subnet.public[*].id
}

output "private_subnet_ids" {
  description = "IDs of the two private subnets."
  value       = aws_subnet.private[*].id
}

# ---------------------------------------------------------
# Internet Gateway Output
# ---------------------------------------------------------

output "internet_gateway_id" {
  description = "ID of the VPC Internet Gateway."
  value       = aws_internet_gateway.this.id
}

# ---------------------------------------------------------
# NAT Gateway Outputs
# ---------------------------------------------------------

output "nat_gateway_id" {
  description = "ID of the single NAT Gateway."
  value       = aws_nat_gateway.this.id
}

output "nat_eip_public_ip" {
  description = "Public IPv4 address allocated to the NAT Gateway."
  value       = aws_eip.nat.public_ip
}

# ---------------------------------------------------------
# Route Table Outputs
# ---------------------------------------------------------

output "public_route_table_id" {
  description = "ID of the shared public route table."
  value       = aws_route_table.public.id
}

output "private_route_table_ids" {
  description = "IDs of the two private route tables."
  value       = aws_route_table.private[*].id
}
