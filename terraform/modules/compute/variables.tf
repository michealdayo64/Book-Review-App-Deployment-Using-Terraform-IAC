variable "project_name" {
  description = "Project name used in compute resource names and tags."
  type        = string
}

variable "environment" {
  description = "Deployment environment used in compute resource names and tags."
  type        = string
}


/**variable "repository_url" {
  description = "HTTPS URL of the application repository."
  type        = string
}**/

/**variable "repository_branch" {
  description = "Git branch deployed on the instances."
  type        = string
}**/

variable "public_subnet_ids" {
  description = "Public Web subnet IDs for the Web Auto Scaling Group."
  type        = list(string)
}

variable "app_subnet_ids" {
  description = "Private Application subnet IDs for the Application Auto Scaling Group."
  type        = list(string)
}

variable "ssh_public_key_path" {
  description = "Path to the SSH public key used to create the EC2 key pair."
  type        = string
}

variable "nat_gateway_ids" {
  description = "NAT gateway IDs required for private Application tier bootstrap."
  type        = list(string)
}

variable "web_security_group_id" {
  description = "Security group ID for Web instances."
  type        = string
}

variable "app_security_group_id" {
  description = "Security group ID for Application instances."
  type        = string
}

/** variable "web_target_group_arn" {
  description = "Public ALB target group ARN for Web instances."
  type        = string
}

variable "app_target_group_arn" {
  description = "Internal ALB target group ARN for Application instances."
  type        = string
}

variable "internal_lb_dns_name" {
  description = "Private DNS name used by Web Nginx to proxy API requests."
  type        = string
}

variable "public_lb_dns_name" {
  description = "Public ALB DNS name allowed by the backend CORS configuration."
  type        = string
} **/

variable "compute_instance_type" {
  description = "EC2 instance type used by both Web and Application Auto Scaling Groups."
  type        = string
}

variable "db_host" {
  description = "Private address of the RDS primary."
  type        = string
}

variable "db_name" {
  description = "Name of the application database."
  type        = string
}

variable "db_master_username" {
  description = "Master username for the MySQL database."
  type        = string
}

variable "master_user_password" {
  description = "Password for RDS Database"
  type        = string
  sensitive   = true
}

/**variable "master_user_secret_arn" {
  description = "AWS-managed RDS master secret ARN; the secret value is retrieved at runtime."
  type        = string
  sensitive   = true
}**/


variable "tags" {
  description = "Additional tags applied to compute resources."
  type        = map(string)
  default     = {}
}

