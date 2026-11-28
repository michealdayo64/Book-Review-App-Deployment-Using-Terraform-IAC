variable "project_name" {
  description = "Project name used in resource names and tags."
  type        = string
}

variable "environment" {
  description = "Deployment environment used in resource names and tags."
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC."
  type        = string
}

variable "public_subnet_cidrs" {
  description = "CIDR blocks for the two public web subnets."
  type        = list(string)

  validation {
    condition     = join(",", var.public_subnet_cidrs) == "10.0.1.0/24,10.0.2.0/24"
    error_message = "Public subnet CIDRs must be 10.0.1.0/24 and 10.0.2.0/24."
  }
}

variable "app_subnet_cidrs" {
  description = "CIDR blocks for the two private application subnets."
  type        = list(string)


  validation {
    condition     = join(",", var.app_subnet_cidrs) == "10.0.11.0/24,10.0.12.0/24"
    error_message = "Application subnet CIDRs must be 10.0.11.0/24 and 10.0.12.0/24."
  }
}

variable "db_subnet_cidrs" {
  description = "CIDR blocks for the two private database subnets."
  type        = list(string)

  validation {
    condition     = join(",", var.db_subnet_cidrs) == "10.0.21.0/24,10.0.22.0/24"
    error_message = "Database subnet CIDRs must be 10.0.21.0/24 and 10.0.22.0/24."
  }
}

variable "enable_nat_gateway" {
  description = "Create one NAT gateway in the first public subnet for application-tier outbound connectivity."
  type        = bool
}

variable "tags" {
  description = "Additional tags applied to network resources."
  type        = map(string)
}
