variable "project_name" {
  description = "Project name used in security group names and tags."
  type        = string
}

variable "environment" {
  description = "Deployment environment used in security group names and tags."
  type        = string
}

variable "vpc_id" {
  description = "ID of the VPC that contains the tier subnets."
  type        = string
}

variable "vpc_cidr_block" {
  description = "CIDR block of the VPC, recorded on security group tags for network traceability."
  type        = string
}

variable "public_subnet_cidrs" {
  description = "CIDR blocks of the public Web tier subnets."
  type        = list(string)
}

variable "app_subnet_cidrs" {
  description = "CIDR blocks of the private Application tier subnets."
  type        = list(string)
}

variable "db_subnet_cidrs" {
  description = "CIDR blocks of the private Database tier subnets."
  type        = list(string)
}

variable "allowed_admin_ip" {
  description = "CIDR block for the admin IP address allowed to access the bastion host."
  type        = string
}

variable "tags" {
  description = "Additional tags applied to security groups."
  type        = map(string)
  default     = {}
}
