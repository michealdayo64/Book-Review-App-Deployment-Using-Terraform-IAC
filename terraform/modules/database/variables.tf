variable "project_name" {
  description = "Project name used in database resource names and tags."
  type        = string
}

variable "environment" {
  description = "Deployment environment used in database resource names and tags."
  type        = string
}

variable "db_subnet_ids" {
  description = "IDs of the private database subnets spanning both Availability Zones."
  type        = list(string)
}

variable "db_security_group_id" {
  description = "Security group ID that permits MySQL only from the Application security group."
  type        = string
}

variable "db_name" {
  description = "Name of the initial MySQL database."
  type        = string
}

variable "master_username" {
  description = "Master username; AWS manages its password in Secrets Manager."
  type        = string
}

variable "master_user_password" {
  description = "Master user password for the MySQL database."
  type        = string
  sensitive   = true
}

variable "engine_version" {
  description = "Supported MySQL engine version for the selected AWS region."
  type        = string
}

variable "instance_class" {
  description = "RDS instance class used for the primary and read replica."
  type        = string
}

variable "allocated_storage" {
  description = "Initial allocated database storage in GiB."
  type        = number
}

variable "tags" {
  description = "Additional tags applied to database resources."
  type        = map(string)
  default     = {}
}
