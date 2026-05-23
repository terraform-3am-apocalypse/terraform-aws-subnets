# Terraform AWS Subnet Module

A generic Terraform module to create Public and Private Subnets
for 3-tier architecture across multiple Availability Zones.

## Usage

```hcl
module "subnet" {
  source  = "terraform-3am-apocalypse/subnet/aws"
  version = "1.0.0"

  vpc_id       = module.vpc.vpc_id
  project_name = "three-tier"
  environment  = "prod"

  public_subnet_cidrs      = ["10.0.1.0/24", "10.0.2.0/24"]
  private_app_subnet_cidrs = ["10.0.3.0/24", "10.0.4.0/24"]
  private_db_subnet_cidrs  = ["10.0.5.0/24", "10.0.6.0/24"]

  availability_zones = ["us-east-1a", "us-east-1b"]

  tags = {
    Project = "three-tier-architecture"
  }
}