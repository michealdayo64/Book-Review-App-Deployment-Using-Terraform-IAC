terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

module "network" {
  source = "./modules/network"

  project_name        = var.project_name
  environment         = var.environment
  vpc_cidr            = var.vpc_cidr
  public_subnet_cidrs = var.public_subnet_cidrs
  app_subnet_cidrs    = var.app_subnet_cidrs
  db_subnet_cidrs     = var.db_subnet_cidrs
  enable_nat_gateway  = var.enable_nat_gateway
  tags                = var.tags
}

module "security" {
  source = "./modules/security"

  project_name        = var.project_name
  environment         = var.environment
  vpc_id              = module.network.vpc_id
  vpc_cidr_block      = module.network.vpc_cidr_block
  public_subnet_cidrs = module.network.public_subnet_cidrs
  app_subnet_cidrs    = module.network.app_subnet_cidrs
  db_subnet_cidrs     = module.network.db_subnet_cidrs
  allowed_admin_ip    = var.allowed_admin_ip
  tags                = var.tags
}

module "load_balancing" {
  source = "./modules/load_balancing"

  project_name                  = var.project_name
  environment                   = var.environment
  vpc_id                        = module.network.vpc_id
  public_subnet_ids             = module.network.public_subnet_ids
  app_subnet_ids                = module.network.app_subnet_ids
  public_lb_security_group_id   = module.security.public_lb_security_group_id
  internal_lb_security_group_id = module.security.internal_lb_security_group_id
  tags                          = var.tags
}

module "database" {
  source = "./modules/database"

  project_name         = var.project_name
  environment          = var.environment
  db_subnet_ids        = module.network.db_subnet_ids
  db_security_group_id = module.security.db_security_group_id
  db_name              = var.db_name
  master_username      = var.db_master_username
  master_user_password = var.master_user_password
  engine_version       = var.db_engine_version
  instance_class       = var.db_instance_class
  allocated_storage    = var.db_allocated_storage
  tags                 = var.tags
}

/**module "jwt_secret" {
  source = "./modules/jwt_secret"

}**/

module "compute" {
  source = "./modules/compute"

  project_name           = var.project_name
  environment            = var.environment
  public_subnet_ids      = module.network.public_subnet_ids
  app_subnet_ids         = module.network.app_subnet_ids
  nat_gateway_ids        = module.network.nat_gateway_ids
  web_security_group_id  = module.security.web_security_group_id
  app_security_group_id  = module.security.app_security_group_id
  compute_instance_type   = var.compute_instance_type
  //web_target_group_arn   = module.load_balancing.web_target_group_arn
  //app_target_group_arn   = module.load_balancing.app_target_group_arn
  //internal_lb_dns_name   = module.load_balancing.internal_lb_dns_name
  //public_lb_dns_name     = module.load_balancing.public_lb_dns_name
  db_host                = module.database.db_host
  db_name                = module.database.db_name
  db_master_username     = module.database.db_master_username
  master_user_password   = module.database.master_user_password
  ssh_public_key_path    = var.ssh_public_key_path
  tags                   = var.tags
}
