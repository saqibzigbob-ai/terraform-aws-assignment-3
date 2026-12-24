
# ==========================================
# Assignment No. 3 - Terraform Practice
# EC2 + MySQL RDS + S3
# AWS Region: ap-southeast-2
# ==========================================

terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.0"
    }
  }
}

# AWS Provider
provider "aws" {
  region = "ap-southeast-2"
}

# AWS Account Information
data "aws_caller_identity" "current" {}

# Default VPC
data "aws_vpc" "default" {
  default = true
}

# Latest Amazon Linux 2023 AMI
data "aws_ssm_parameter" "al2023" {
  name = "/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64"
}

# ==========================================
# 1. EC2 Security Group
# ==========================================

resource "aws_security_group" "ec2" {
  name        = "assignment3-ec2-sg"
  description = "Security group for assignment EC2"
  vpc_id      = data.aws_vpc.default.id

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "assignment3-ec2-sg"
  }
}

# ==========================================
# 2. RDS Security Group
# MySQL access only from EC2
# ==========================================

resource "aws_security_group" "rds" {
  name        = "assignment3-rds-sg"
  description = "Allow MySQL only from EC2"
  vpc_id      = data.aws_vpc.default.id

  ingress {
    description     = "MySQL access from EC2"
    from_port       = 3306
    to_port         = 3306
    protocol        = "tcp"
    security_groups = [aws_security_group.ec2.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "assignment3-rds-sg"
  }
}

# ==========================================
# 3. EC2 Instance
# ==========================================

resource "aws_instance" "web" {
  ami                         = data.aws_ssm_parameter.al2023.value
  instance_type               = "t3.micro"
  vpc_security_group_ids      = [aws_security_group.ec2.id]
  associate_public_ip_address = true

  tags = {
    Name = "assignment3-ec2"
  }
}

# ==========================================
# 4. MySQL RDS Instance
# ==========================================

resource "aws_db_instance" "mysql" {
  identifier          = "assignment3-mysql"
  engine              = "mysql"
  instance_class      = "db.t3.micro"
  allocated_storage   = 20
  storage_type        = "gp3"

  db_name  = "assignmentdb"
  username = "adminuser"
  password = var.db_password

  vpc_security_group_ids = [
    aws_security_group.rds.id
  ]

  publicly_accessible      = false
  multi_az                 = false
  storage_encrypted        = true
  backup_retention_period  = 0
  skip_final_snapshot      = true
  deletion_protection      = false

  tags = {
    Name = "assignment3-mysql"
  }
}

# ==========================================
# 5. S3 Bucket
# ==========================================

resource "aws_s3_bucket" "assignment" {
  bucket = "terraform-assignment3-${data.aws_caller_identity.current.account_id}-ap-southeast-2"

  tags = {
    Name = "terraform-assignment3"
  }
}

# ==========================================
# OUTPUTS
# ==========================================

output "ec2_instance_id" {
  value = aws_instance.web.id
}

output "ec2_public_ip" {
  value = aws_instance.web.public_ip
}

output "rds_endpoint" {
  value = aws_db_instance.mysql.endpoint
}

output "s3_bucket_name" {
  value = aws_s3_bucket.assignment.bucket
}
