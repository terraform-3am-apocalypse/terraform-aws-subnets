variable "vpc_id" {
  description = "The ID of the VPC where subnets will be created"
  type        = string
}

variable "environment" {
  description = "Environment name (dev, staging, prod)"
  type        = string
  default     = "dev"
}

variable "project_name" {
  description = "Name of the project"
  type        = string
}

# ---------- PUBLIC SUBNET VARIABLES ----------
variable "public_subnet_cidrs" {
  description = "List of CIDR blocks for public subnets (Web Tier)"
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

# ---------- PRIVATE APP SUBNET VARIABLES ----------
variable "private_app_subnet_cidrs" {
  description = "List of CIDR blocks for private subnets (App Tier)"
  type        = list(string)
  default     = ["10.0.3.0/24", "10.0.4.0/24"]
}

# ---------- PRIVATE DB SUBNET VARIABLES ----------
variable "private_db_subnet_cidrs" {
  description = "List of CIDR blocks for private subnets (Database Tier)"
  type        = list(string)
  default     = ["10.0.5.0/24", "10.0.6.0/24"]
}

# ---------- AVAILABILITY ZONES ----------
variable "availability_zones" {
  description = "List of availability zones to use"
  type        = list(string)
  default     = ["us-east-1a", "us-east-1b"]
}

variable "tags" {
  description = "Additional tags for all resources"
  type        = map(string)
  default     = {}
}