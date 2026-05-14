terraform {
  required_version = ">= 1.6.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}
 
provider "aws" {
  region = var.aws_region
}

# Dev Environment VPC
module "vpc_dev" {
  source = "./modules/vpc"
  
  project_name         = var.project_name
  environment          =  "dev"
  vpc_cidr             = "10.0.0.0/16"
  availability_zones   = ["eu-central-1a", "eu-central-1b"]
  public_subnet_cidrs  = ["10.0.1.0/24", "10.0.2.0/24"]
  private_subnet_cidrs = ["10.0.11.0/24", "10.0.12.0/24"]
  
  enable_nat_gateway   = true
  single_nat_gateway   = true  # Cost savings for dev
  
  tags = {
    Owner = "DevTeam"
  }
}
 
# Use module outputs
output "dev_vpc_id" {
  value = module.vpc_dev.vpc_id
}
 
output "dev_public_subnets" {
  value = module.vpc_dev.public_subnet_ids
}

# Prod Environment VPC
module "vpc_prod" {
  source = "./modules/vpc"

  project_name         = var.project_name
  environment          = "prod"
  vpc_cidr             = "10.1.0.0/16"     # Use a different CIDR range
  availability_zones   = ["eu-central-1a", "eu-central-1b"]
  public_subnet_cidrs  = ["10.1.1.0/24", "10.1.2.0/24"]
  private_subnet_cidrs = ["10.1.11.0/24", "10.1.12.0/24"]
  
  enable_nat_gateway   = true
  single_nat_gateway   = false  # HA: Creates one NAT Gateway per public subnet
  
  tags = {
    Owner      = "Platform-Team"
    Compliance = "SOC2"
  }
}

# Add output for Prod VPC
output "prod_vpc_id" {
  description = "The ID of the Prod VPC"
  value       = module.vpc_prod.vpc_id
}