output "web_security_group_id" {
  description = "ID of the Web targets security group."
  value       = aws_security_group.web.id
}

output "public_lb_security_group_id" {
  description = "ID of the internet-facing load balancer security group."
  value       = aws_security_group.public_lb.id
}

output "internal_lb_security_group_id" {
  description = "ID of the internal load balancer security group."
  value       = aws_security_group.internal_lb.id
}

output "app_security_group_id" {
  description = "ID of the private Application tier security group."
  value       = aws_security_group.app.id
}

output "db_security_group_id" {
  description = "ID of the private Database tier security group."
  value       = aws_security_group.db.id
}
