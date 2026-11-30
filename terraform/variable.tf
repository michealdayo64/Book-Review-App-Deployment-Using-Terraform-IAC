variable "aws_region" {
  description = "AWS region where the network will be created."
  type        = string
}

variable "project_name" {
  description = "Project name used in resource names and tags."
  type        = string
}

variable "environment" {
  description = "Deployment environment used in resource names and tags."
  type        = string
}

variable "allowed_admin_ip" {
  description = "CIDR block for the admin IP address allowed to access the bastion host."
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC."
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidrs" {
  description = "CIDR blocks for the two public web subnets."
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "app_subnet_cidrs" {
  description = "CIDR blocks for the two private application subnets."
  type        = list(string)
  default     = ["10.0.11.0/24", "10.0.12.0/24"]
}

variable "db_subnet_cidrs" {
  description = "CIDR blocks for the two private database subnets."
  type        = list(string)
  default     = ["10.0.21.0/24", "10.0.22.0/24"]
}

variable "enable_nat_gateway" {
  description = "Create a NAT gateway for application-tier outbound connectivity."
  type        = bool
  default     = true
}

variable "ssh_public_key_path" {
  description = "Path to the SSH public key used to create the EC2 key pair."
  type        = string
}

variable "db_name" {
  description = "Name of the initial MySQL database."
  type        = string
  default     = "bookreview"
}

variable "db_master_username" {
  description = "Master username for the MySQL database; the password is managed by AWS."
  type        = string
}

variable "master_user_password" {
  description = "Master user password for the MySQL database."
  type        = string
  sensitive   = true
}

variable "db_engine_version" {
  description = "Supported MySQL engine version for the selected AWS region."
  type        = string
}

variable "db_instance_class" {
  description = "RDS instance class used for the primary and read replica."
  type        = string
}

variable "db_allocated_storage" {
  description = "Initial allocated database storage in GiB."
  type        = number
  default     = 20
}

variable "compute_instance_type" {
  description = "EC2 instance type used by both Web and Application Auto Scaling Groups."
  type        = string
  default     = "t3.micro"
}

/** variable "application_repository_url" {
  description = "HTTPS URL of the Book Review application repository."
  type        = string
  default     = "https://github.com/pravinmishraaws/book-review-app.git"
} **/

/** variable "application_repository_branch" {
  description = "Git branch deployed to Web and Application instances."
  type        = string
  default     = "main"
} **/

variable "tags" {
  description = "Additional tags applied to network resources."
  type        = map(string)
  default     = {}
}
