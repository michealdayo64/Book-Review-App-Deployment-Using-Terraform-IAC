variable "project_name" {
  description = "Project name used in load balancer names and tags."
  type        = string
}

variable "environment" {
  description = "Deployment environment used in load balancer names and tags."
  type        = string
}

variable "vpc_id" {
  description = "ID of the VPC that contains the load balancers and targets."
  type        = string
}

variable "public_subnet_ids" {
  description = "IDs of the public Web subnets for the internet-facing load balancer."
  type        = list(string)
}

variable "app_subnet_ids" {
  description = "IDs of the private Application subnets for the internal load balancer."
  type        = list(string)
}

variable "public_lb_security_group_id" {
  description = "Security group ID for the internet-facing load balancer."
  type        = string
}

variable "internal_lb_security_group_id" {
  description = "Security group ID for the internal load balancer."
  type        = string
}

variable "tags" {
  description = "Additional tags applied to load balancers and target groups."
  type        = map(string)
  default     = {}
}
