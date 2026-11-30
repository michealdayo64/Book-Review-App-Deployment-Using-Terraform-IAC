locals {
  name_prefix = "${var.project_name}-${var.environment}"
  common_tags = merge(var.tags, {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  })
}

data "aws_ami" "ubuntu" {
  most_recent = true
  owners = ["099720109477"]

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  filter {
    name   = "root-device-type"
    values = ["ebs"]
  }

  filter {
    name   = "architecture"
    values = ["x86_64"]
  }
}

# Create EC2 Key Pair
resource "aws_key_pair" "deployer1" {
  key_name   = "${var.project_name}-key"
  public_key = file(pathexpand(var.ssh_public_key_path))

  tags = {
    Name = "${var.project_name}-key"
  }
}

resource "aws_instance" "frontend" {
  //count        = length(var.public_subnet_ids)
  ami           = data.aws_ami.ubuntu.id
  instance_type = var.compute_instance_type
  key_name      = aws_key_pair.deployer1.key_name
  subnet_id     = var.public_subnet_ids[0]
  vpc_security_group_ids = [
    var.web_security_group_id
  ]

  associate_public_ip_address = true

  tags = merge(local.common_tags, {
    Name = "${local.name_prefix}-web-instance"
  })
  
}

resource "aws_instance" "backend" {
  //count        = length(var.app_subnet_ids)
  ami           = data.aws_ami.ubuntu.id
  instance_type = var.compute_instance_type
  key_name      = aws_key_pair.deployer1.key_name
  subnet_id     = var.app_subnet_ids[0]
  vpc_security_group_ids = [
    var.app_security_group_id
  ]
  associate_public_ip_address = false

  tags = merge(local.common_tags, {
    Name = "${local.name_prefix}-app-instance"
  })
  
}

/**resource "aws_iam_role" "web" {
  name = "${local.name_prefix}-web-ec2-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Action = "sts:AssumeRole"
      Principal = {
        Service = "ec2.amazonaws.com"
      }
    }]
  })

  tags = merge(local.common_tags, {
    Name = "${local.name_prefix}-web-ec2-role"
    Tier = "web"
  })
}

resource "aws_iam_role_policy_attachment" "web_ssm" {
  role       = aws_iam_role.web.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

resource "aws_iam_instance_profile" "web" {
  name = "${local.name_prefix}-web-instance-profile"
  role = aws_iam_role.web.name

  tags = merge(local.common_tags, {
    Name = "${local.name_prefix}-web-instance-profile"
    Tier = "web"
  })
}

resource "aws_iam_role" "app" {
  name = "${local.name_prefix}-app-ec2-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Action = "sts:AssumeRole"
      Principal = {
        Service = "ec2.amazonaws.com"
      }
    }]
  })

  tags = merge(local.common_tags, {
    Name = "${local.name_prefix}-app-ec2-role"
    Tier = "application"
  })
}

resource "aws_iam_role_policy_attachment" "app_ssm" {
  role       = aws_iam_role.app.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

/**resource "aws_iam_role_policy" "app_secret" {
  name = "${local.name_prefix}-app-read-runtime-secrets"
  role = aws_iam_role.app.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Action = ["secretsmanager:GetSecretValue"]
      Resource = [
        var.master_user_secret_arn,
        var.jwt_secret_arn,
      ]
    }]
  })
}**/

/** resource "aws_iam_instance_profile" "app" {
  name = "${local.name_prefix}-app-instance-profile"
  role = aws_iam_role.app.name

  tags = merge(local.common_tags, {
    Name = "${local.name_prefix}-app-instance-profile"
    Tier = "application"
  })
} **/

/** resource "aws_launch_template" "web" {
  name_prefix   = "${local.name_prefix}-web-"
  image_id      = data.aws_ami.amazon_linux.id
  instance_type = var.instance_type
  user_data = base64encode(templatefile("${path.module}/templates/web-user-data.sh.tftpl", {
    #repository_url       = var.repository_url
    #repository_branch    = var.repository_branch
    internal_lb_dns_name = var.internal_lb_dns_name
  }))

  iam_instance_profile {
    name = aws_iam_instance_profile.web.name
  }

  metadata_options {
    http_endpoint               = "enabled"
    http_tokens                 = "required"
    http_put_response_hop_limit = 1
  }

  network_interfaces {
    associate_public_ip_address = true
    delete_on_termination       = true
    device_index                = 0
    security_groups             = [var.web_security_group_id]
  }

  block_device_mappings {
    device_name = data.aws_ami.amazon_linux.root_device_name

    ebs {
      delete_on_termination = true
      encrypted             = true
      volume_size           = 20
      volume_type           = "gp3"
    }
  }

  tag_specifications {
    resource_type = "instance"
    tags = merge(local.common_tags, {
      Name = "${local.name_prefix}-web"
      Tier = "web"
    })
  }

  tag_specifications {
    resource_type = "volume"
    tags = merge(local.common_tags, {
      Name = "${local.name_prefix}-web"
      Tier = "web"
    })
  }
} **/

/** resource "aws_launch_template" "app" {
  name_prefix   = "${local.name_prefix}-app-"
  image_id      = data.aws_ami.amazon_linux.id
  instance_type = var.instance_type
  user_data = base64encode(templatefile("${path.module}/templates/app-user-data.sh.tftpl", {
    #repository_url         = var.repository_url
    #repository_branch      = var.repository_branch
    db_host                = var.db_host
    db_name                = var.db_name
    db_user                = var.db_master_username
    public_lb_dns_name     = var.public_lb_dns_name
    master_user_password      = base64encode(var.master_user_password)
    #jwt_secret_arn         = var.jwt_secret_arn
  }))

  iam_instance_profile {
    name = aws_iam_instance_profile.app.name
  }

  metadata_options {
    http_endpoint               = "enabled"
    http_tokens                 = "required"
    http_put_response_hop_limit = 1
  }

  network_interfaces {
    associate_public_ip_address = false
    delete_on_termination       = true
    device_index                = 0
    security_groups             = [var.app_security_group_id]
  }

  block_device_mappings {
    device_name = data.aws_ami.amazon_linux.root_device_name

    ebs {
      delete_on_termination = true
      encrypted             = true
      volume_size           = 20
      volume_type           = "gp3"
    }
  }

  tag_specifications {
    resource_type = "instance"
    tags = merge(local.common_tags, {
      Name = "${local.name_prefix}-app"
      Tier = "application"
    })
  }

  tag_specifications {
    resource_type = "volume"
    tags = merge(local.common_tags, {
      Name = "${local.name_prefix}-app"
      Tier = "application"
    })
  }
} **/

/** resource "aws_autoscaling_group" "web" {
  name                      = "${local.name_prefix}-web-asg"
  min_size                  = 2
  desired_capacity          = 2
  max_size                  = 2
  vpc_zone_identifier       = var.public_subnet_ids
  target_group_arns         = [var.web_target_group_arn]
  health_check_type         = "ELB"
  health_check_grace_period = 1800

  launch_template {
    id      = aws_launch_template.web.id
    version = "$Latest"
  }

  tag {
    key                 = "Name"
    value               = "${local.name_prefix}-web"
    propagate_at_launch = true
  }

  tag {
    key                 = "Project"
    value               = var.project_name
    propagate_at_launch = true
  }

  tag {
    key                 = "Environment"
    value               = var.environment
    propagate_at_launch = true
  }

  tag {
    key                 = "Tier"
    value               = "web"
    propagate_at_launch = true
  }
}** /

/** resource "aws_autoscaling_group" "app" {
  name                      = "${local.name_prefix}-app-asg"
  min_size                  = 2
  desired_capacity          = 2
  max_size                  = 2
  vpc_zone_identifier       = var.app_subnet_ids
  target_group_arns         = [var.app_target_group_arn]
  health_check_type         = "ELB"
  health_check_grace_period = 1800

  launch_template {
    id      = aws_launch_template.app.id
    version = "$Latest"
  }

  tag {
    key                 = "Name"
    value               = "${local.name_prefix}-app"
    propagate_at_launch = true
  }

  tag {
    key                 = "Project"
    value               = var.project_name
    propagate_at_launch = true
  }

  tag {
    key                 = "Environment"
    value               = var.environment
    propagate_at_launch = true
  }

  tag {
    key                 = "Tier"
    value               = "application"
    propagate_at_launch = true
  }

  lifecycle { 
    precondition {
      condition     = length(var.nat_gateway_ids) > 0
      error_message = "The private Application tier requires a NAT gateway for HTTPS bootstrap and Secrets Manager access."
    }
  }
} **/
