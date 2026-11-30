output "primary_address" {
  description = "Address of the private Multi-AZ MySQL primary."
  value       = aws_db_instance.primary.address
}

output "db_host" {
  description = "Hostname of the private Multi-AZ MySQL primary."
  value       = aws_db_instance.primary.address
}

output "db_name" {
  description = "Name of the application database."
  value       = aws_db_instance.primary.db_name
}

/** output "db_username" {
  description = "Master username for the MySQL primary."
  value       = aws_db_instance.primary.username
} **/

output "db_endpoint" {
  description = "Hostname and port of the private Multi-AZ MySQL primary."
  value       = aws_db_instance.primary.endpoint
}

/**output "db_master_user_secret_arn" {
  description = "ARN of the AWS-managed master user secret."
  value       = aws_db_instance.primary.master_user_secret[0].secret_arn
  sensitive   = true
}**/

output "db_master_username" {
  description = "Master username for the MySQL primary."
  value       = aws_db_instance.primary.username
}

output "master_user_password" {
  description = "Master user password for the MySQL primary."
  value       = aws_db_instance.primary.password
  sensitive   = true
}

output "port" {
  description = "Port of the MySQL database."
  value       = aws_db_instance.primary.port
}

/**output "read_replica_address" {
  description = "Address of the private MySQL read replica."
  value       = aws_db_instance.read_replica.address
}**/
