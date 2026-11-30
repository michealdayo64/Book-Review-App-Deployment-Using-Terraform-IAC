/**output "vpc_id" {
  description = "ID of the created VPC."
  value       = module.network.vpc_id
}

output "public_subnet_ids" {
  description = "IDs of the public web subnets."
  value       = module.network.public_subnet_ids
}

output "app_subnet_ids" {
  description = "IDs of the private application subnets."
  value       = module.network.app_subnet_ids
}

output "db_subnet_ids" {
  description = "IDs of the private database subnets."
  value       = module.network.db_subnet_ids
}

output "availability_zones" {
  description = "Availability Zones used by the network."
  value       = module.network.availability_zones
}

output "public_route_table_id" {
  description = "ID of the public web route table."
  value       = module.network.public_route_table_id
}

output "app_route_table_ids" {
  description = "IDs of the application route tables."
  value       = module.network.app_route_table_ids
}

output "db_route_table_ids" {
  description = "IDs of the database route tables."
  value       = module.network.db_route_table_ids
}

output "internet_gateway_id" {
  description = "ID of the VPC Internet Gateway."
  value       = module.network.internet_gateway_id
}

output "nat_gateway_ids" {
  description = "IDs of the NAT gateways, or an empty list when NAT gateways are disabled."
  value       = module.network.nat_gateway_ids
}

output "web_security_group_id" {
  description = "Security group ID for the Web targets."
  value       = module.security.web_security_group_id
}

output "public_lb_security_group_id" {
  description = "Security group ID for the internet-facing load balancer."
  value       = module.security.public_lb_security_group_id
}

output "internal_lb_security_group_id" {
  description = "Security group ID for the internal load balancer."
  value       = module.security.internal_lb_security_group_id
}

output "app_security_group_id" {
  description = "Security group ID for the private Application tier."
  value       = module.security.app_security_group_id
}

output "db_security_group_id" {
  description = "Security group ID for the private Database tier."
  value       = module.security.db_security_group_id
}**/

/** output "public_lb_dns_name" {
  description = "DNS name of the internet-facing Web load balancer."
  value       = module.load_balancing.public_lb_dns_name
}

output "web_target_group_arn" {
  description = "ARN of the Web frontend target group on port 3000."
  value       = module.load_balancing.web_target_group_arn
}

output "internal_lb_dns_name" {
  description = "DNS name of the private Application load balancer."
  value       = module.load_balancing.internal_lb_dns_name
}

output "app_target_group_arn" {
  description = "ARN of the backend target group on port 3001."
  value       = module.load_balancing.app_target_group_arn
} **/ 

output "database_endpoint" {
  description = "Address of the private Multi-AZ MySQL primary."
  value       = module.database.primary_address
}

output "database_port" {
  description = "Port of the private MySQL database."
  value       = module.database.port
}

/**output "database_read_replica_endpoint" {
  description = "Address of the private MySQL read replica."
  value       = module.database.read_replica_address
}**/

output "db_host" {
  description = "Hostname of the private Multi-AZ MySQL primary."
  value       = module.database.db_host
}

output "db_name" {
  description = "Name of the application database."
  value       = module.database.db_name
}

/** output "db_username" {
  description = "Master username for the MySQL primary."
  value       = module.database.db_username
} **/

output "db_endpoint" {
  description = "Hostname and port of the private Multi-AZ MySQL primary."
  value       = module.database.db_endpoint
}

/**output "db_master_user_secret_arn" {
  description = "ARN of the AWS-managed master user secret; sensitive metadata."
  value       = module.database.db_master_user_secret_arn
  sensitive   = true
}**/

output "db_master_username" {
  description = "Master username for the MySQL primary."
  value       = module.database.db_master_username
}

/** output "web_asg_name" {
  description = "Name of the Web tier Auto Scaling Group."
  value       = module.compute.web_asg_name
}

output "app_asg_name" {
  description = "Name of the private Application tier Auto Scaling Group."
  value       = module.compute.app_asg_name
} **/
