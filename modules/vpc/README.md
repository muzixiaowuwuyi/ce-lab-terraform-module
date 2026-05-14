# VPC Terraform Module
 
Creates a multi-AZ VPC with public and private subnets, Internet Gateway, and NAT Gateway.
 
## Features
 
- Multi-AZ deployment (2+ availability zones)
- Public and private subnets
- Internet Gateway for public subnet internet access
- NAT Gateway for private subnet outbound access
- Configurable single or multi-AZ NAT Gateway
- Comprehensive tagging strategy
 
## Usage
 
\`\`\`hcl
module "vpc" {
  source = "./modules/vpc"
  
  project_name         = "myproject"
  environment          = "dev"
  vpc_cidr             = "10.0.0.0/16"
  availability_zones   = ["us-east-1a", "us-east-1b"]
  public_subnet_cidrs  = ["10.0.1.0/24", "10.0.2.0/24"]
  private_subnet_cidrs = ["10.0.11.0/24", "10.0.12.0/24"]
  
  enable_nat_gateway   = true
  single_nat_gateway   = true  # Cost savings for dev
  
  tags = {
    Owner = "DevTeam"
  }
}
\`\`\`
 
## Inputs
 
| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| project_name | Project name | `string` | n/a | yes |
| environment | Environment (dev/staging/prod) | `string` | n/a | yes |
| vpc_cidr | VPC CIDR block | `string` | `"10.0.0.0/16"` | no |
| availability_zones | List of AZs | `list(string)` | n/a | yes |
| public_subnet_cidrs | Public subnet CIDRs | `list(string)` | n/a | yes |
| private_subnet_cidrs | Private subnet CIDRs | `list(string)` | n/a | yes |
| enable_nat_gateway | Enable NAT Gateway | `bool` | `true` | no |
| single_nat_gateway | Use single NAT | `bool` | `false` | no |
| tags | Additional tags | `map(string)` | `{}` | no |
 
## Outputs
 
| Name | Description |
|------|-------------|
| vpc_id | VPC ID |
| vpc_cidr | VPC CIDR block |
| public_subnet_ids | Public subnet IDs |
| private_subnet_ids | Private subnet IDs |
| internet_gateway_id | Internet Gateway ID |
| nat_gateway_ids | NAT Gateway IDs |
 
## Examples
 
See `examples/` directory for usage examples.