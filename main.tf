terraform {
  required_version = ">= 1.0.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 4.0"
    }
  }
}

# ---------- PUBLIC SUBNETS ----------
resource "aws_subnet" "public" {
  for_each = var.public_subnets

  vpc_id                  = var.vpc_id
  cidr_block              = each.value.cidr_block
  availability_zone       = each.value.availability_zone
  map_public_ip_on_launch = true

  tags = merge(
    {
      Name        = "${var.project_name}-${each.key}"
      Environment = var.environment
      Type        = "Public"
      ManagedBy   = "Terraform"
    },
    var.tags
  )
}

# ---------- PRIVATE SUBNETS ----------
resource "aws_subnet" "private" {
  for_each = var.private_subnets

  vpc_id                  = var.vpc_id
  cidr_block              = each.value.cidr_block
  availability_zone       = each.value.availability_zone
  map_public_ip_on_launch = false

  tags = merge(
    {
      Name        = "${var.project_name}-${each.key}"
      Environment = var.environment
      Type        = "Private"
      ManagedBy   = "Terraform"
    },
    var.tags
  )
}