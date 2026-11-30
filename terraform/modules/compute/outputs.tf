/** output "web_asg_name" {
  description = "Name of the Web tier Auto Scaling Group."
  value       = aws_autoscaling_group.web.name
}

output "app_asg_name" {
  description = "Name of the private Application tier Auto Scaling Group."
  value       = aws_autoscaling_group.app.name
} **/
