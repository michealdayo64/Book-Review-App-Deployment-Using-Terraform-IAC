output "vpc_id" {
  description = "ID of the created VPC."
  value       = aws_vpc.this.id
}

output "vpc_cidr_block" {
  description = "CIDR block of the VPC."
  value       = aws_vpc.this.cidr_block
}

output "public_subnet_ids" {
  description = "IDs of the two public web subnets."
  value       = aws_subnet.public[*].id
}

output "public_subnet_cidrs" {
  description = "CIDR blocks of the two public web subnets."
  value       = aws_subnet.public[*].cidr_block
}

output "app_subnet_ids" {
  description = "IDs of the two private application subnets."
  value       = aws_subnet.app[*].id
}

output "app_subnet_cidrs" {
  description = "CIDR blocks of the two private application subnets."
  value       = aws_subnet.app[*].cidr_block
}

output "db_subnet_ids" {
  description = "IDs of the two private database subnets."
  value       = aws_subnet.db[*].id
}

output "db_subnet_cidrs" {
  description = "CIDR blocks of the two private database subnets."
  value       = aws_subnet.db[*].cidr_block
}

output "availability_zones" {
  description = "Availability Zones used by the network module."
  value       = local.availability_zones
}

output "public_route_table_id" {
  description = "ID of the public web route table."
  value       = aws_route_table.public.id
}

output "app_route_table_ids" {
  description = "IDs of the application route tables."
  value       = aws_route_table.app[*].id
}

output "db_route_table_ids" {
  description = "IDs of the database route tables."
  value       = aws_route_table.db[*].id
}

output "internet_gateway_id" {
  description = "ID of the VPC Internet Gateway."
  value       = aws_internet_gateway.this.id
}

output "nat_gateway_ids" {
  description = "IDs of the NAT gateways, or an empty list when NAT gateways are disabled."
  value       = aws_nat_gateway.this[*].id
}
