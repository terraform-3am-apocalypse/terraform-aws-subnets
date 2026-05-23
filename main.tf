terraform {
  required_version = ">= 1.0.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 4.0"
    }
  }
}

# ---------- PUBLIC SUBNETS (Web Tier) ----------
resource "aws_subnet" "public" {
  count = length(var.public_subnet_cidrs)

  vpc_id                  = var.vpc_id
  cidr_block              = var.public_subnet_cidrs[count.index]
  availability_zone       = var.availability_zones[count.index]
  map_public_ip_on_launch = true

  tags = merge(
    {
      Name        = "${var.project_name}-public-subnet-${count.index + 1}"
      Environment = var.environment
      Tier        = "Web"
      Type        = "Public"
      ManagedBy   = "Terraform"
    },
    var.tags
  )
}

# ---------- PRIVATE APP SUBNETS (App Tier) ----------
resource "aws_subnet" "private_app" {
  count = length(var.private_app_subnet_cidrs)

  vpc_id                  = var.vpc_id
  cidr_block              = var.private_app_subnet_cidrs[count.index]
  availability_zone       = var.availability_zones[count.index]
  map_public_ip_on_launch = false

  tags = merge(
    {
      Name        = "${var.project_name}-private-app-subnet-${count.index + 1}"
      Environment = var.environment
      Tier        = "App"
      Type        = "Private"
      ManagedBy   = "Terraform"
    },
    var.tags
  )
}

# ---------- PRIVATE DB SUBNETS (Database Tier) ----------
resource "aws_subnet" "private_db" {
  count = length(var.private_db_subnet_cidrs)

  vpc_id                  = var.vpc_id
  cidr_block              = var.private_db_subnet_cidrs[count.index]
  availability_zone       = var.availability_zones[count.index]
  map_public_ip_on_launch = false

  tags = merge(
    {
      Name        = "${var.project_name}-private-db-subnet-${count.index + 1}"
      Environment = var.environment
      Tier        = "Database"
      Type        = "Private"
      ManagedBy   = "Terraform"
    },
    var.tags
  )
}