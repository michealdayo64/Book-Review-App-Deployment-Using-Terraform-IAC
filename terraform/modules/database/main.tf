locals {
  name_prefix = "${var.project_name}-${var.environment}"
  common_tags = merge(var.tags, {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
    Tier        = "database"
  })
}

resource "aws_db_subnet_group" "this" {
  name        = "${local.name_prefix}-db-subnets"
  subnet_ids  = var.db_subnet_ids
  description = "Private database subnets across the configured Availability Zones."

  tags = merge(local.common_tags, {
    Name = "${local.name_prefix}-db-subnets"
  })
}

resource "aws_db_instance" "primary" {
  identifier                  = "${local.name_prefix}-mysql"
  engine                      = "mysql"
  engine_version              = var.engine_version
  instance_class              = var.instance_class
  allocated_storage           = var.allocated_storage
  storage_type                = "gp2"
  storage_encrypted           = true
  db_name                     = var.db_name
  username                    = var.master_username
  password                    = var.master_user_password
  port                        = 3306

  db_subnet_group_name   = aws_db_subnet_group.this.name
  vpc_security_group_ids = [var.db_security_group_id]
  publicly_accessible    = false
  multi_az               = true

  backup_retention_period    = 7
  copy_tags_to_snapshot      = true
  auto_minor_version_upgrade = true
  deletion_protection        = true
  skip_final_snapshot        = false
  final_snapshot_identifier  = "${local.name_prefix}-mysql-final"

  tags = merge(local.common_tags, {
    Name = "${local.name_prefix}-mysql"
    Role = "primary"
  })
}

/**resource "aws_db_instance" "read_replica" {
  identifier          = "${local.name_prefix}-mysql-read-replica"
  replicate_source_db = aws_db_instance.primary.arn
  instance_class      = var.instance_class
  port                = 3306

  db_subnet_group_name   = aws_db_subnet_group.this.name
  vpc_security_group_ids = [var.db_security_group_id]
  publicly_accessible    = false
  multi_az               = false

  auto_minor_version_upgrade = true
  deletion_protection        = true
  skip_final_snapshot        = false
  final_snapshot_identifier  = "${local.name_prefix}-mysql-replica-final"

  tags = merge(local.common_tags, {
    Name = "${local.name_prefix}-mysql-read-replica"
    Role = "read-replica"
  })
}**/
