locals {
  name_prefix = "${var.project_name}-${var.environment}"
  common_tags = merge(var.tags, {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
    NetworkCIDR = var.vpc_cidr_block
  })
}

resource "aws_security_group" "public_lb" {
  name        = "${local.name_prefix}-public-lb-sg"
  description = "Internet-facing load balancer ingress"
  vpc_id      = var.vpc_id

  ingress {
    description = "HTTP-frontend"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  #mmm
  ingress {
    description = "HTTPS-frontend"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(local.common_tags, {
    Name = "${local.name_prefix}-public-lb-sg"
    Tier = "web"
  })
}


resource "aws_security_group" "web" {
  name        = "${local.name_prefix}-web-sg"
  description = "Private Web targets; accepts frontend traffic from public subnets."
  vpc_id      = var.vpc_id

  ingress {
    description                  = "Frontend traffic from public load balancer security group."
    from_port                    = 3000
    to_port                      = 3000
    protocol                     = "tcp"
    #security_groups              = [aws_security_group.public_lb.id]
    cidr_blocks                  = ["0.0.0.0/0"]
  }

  ingress {
    description                  = "SSH access from allowed admin IP."
    from_port                    = 22
    to_port                      = 22
    protocol                     = "tcp"
    cidr_blocks                  = [var.allowed_admin_ip]
  }
   egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(local.common_tags, {
    Name = "${local.name_prefix}-web-sg"
    Tier = "web"
  })
}



resource "aws_security_group" "internal_lb" {
  name        = "${local.name_prefix}-internal-lb-sg"
  description = "Internal load balancer get inbound traffic from the Web tier and send outbound traffic to the Application tier."
  vpc_id      = var.vpc_id

  ingress {
    description                  = "Backend traffic from Web tier security group."
    from_port                    = 3001
    to_port                      = 3001
    protocol                     = "tcp"
    security_groups               = [aws_security_group.web.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(local.common_tags, {
    Name = "${local.name_prefix}-internal-lb-sg"
    Tier = "application"
  })
}



resource "aws_security_group" "app" {
  name        = "${local.name_prefix}-app-sg"
  description = "Private Application tier access from the internal load balancer."
  vpc_id      = var.vpc_id

  ingress  {
    description                  = "Application traffic from the internal load balancer security group."
    from_port                    = 3001
    to_port                      = 3001
    protocol                     = "tcp"
    security_groups               = [aws_security_group.internal_lb.id]
  }
  
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(local.common_tags, {
    Name = "${local.name_prefix}-app-sg"
    Tier = "application"
  })
}



resource "aws_security_group" "db" {
  name        = "${local.name_prefix}-db-sg"
  description = "Private MySQL access only from the Application tier."
  vpc_id      = var.vpc_id

  ingress {
    description                  = "MySQL access from the Application tier security group only."
    from_port                    = 3306
    to_port                      = 3306
    protocol                     = "tcp"
    security_groups               = [aws_security_group.app.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(local.common_tags, {
    Name = "${local.name_prefix}-db-sg"
    Tier = "database"
  })
}



