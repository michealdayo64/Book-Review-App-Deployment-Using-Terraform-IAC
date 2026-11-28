output "public_lb_dns_name" {
  description = "DNS name of the internet-facing Web load balancer."
  value       = aws_lb.public.dns_name
}

output "web_target_group_arn" {
  description = "ARN of the Web frontend target group on port 3000."
  value       = aws_lb_target_group.web.arn
}

output "internal_lb_dns_name" {
  description = "DNS name of the private Application load balancer."
  value       = aws_lb.internal.dns_name
}

output "app_target_group_arn" {
  description = "ARN of the backend target group on port 3001."
  value       = aws_lb_target_group.app.arn
}
