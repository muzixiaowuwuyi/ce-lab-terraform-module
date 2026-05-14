# AWS Multi-Environment Infrastructure with Terraform Modules

This project demonstrates how to use a reusable Terraform module to deploy standardized VPC infrastructures across different environments (Development and Production) with varying configurations.

## Project Overview

The goal of this project is to implement the **DRY (Don't Repeat Yourself)** principle by creating a single VPC module that can be tailored to specific environment needs via input variables.

### Key Achievements:
- **Modular Architecture**: Created a custom VPC module located in `modules/vpc/`.
- **Environment Isolation**: Deployed two distinct VPCs (`dev` and `prod`) within the same project.
- **Conditional Logic**: 
  - **Dev**: Optimized for cost with a single NAT Gateway.
  - **Prod**: Optimized for High Availability (HA) with multiple NAT Gateways across different Availability Zones.
- **Version Control**: The VPC module is versioned and hosted on GitHub for remote consumption.

## Infrastructure Design

The module automatically handles the creation of:
- VPC with custom CIDR blocks.
- Public and Private subnets across multiple Availability Zones.
- Internet Gateway (IGW).
- NAT Gateway(s) and Elastic IPs (EIP).
- Public and Private Route Tables with appropriate associations.

## Repository Structure

```text
ce-lab-terraform-module/
├── main.tf              # Root configuration calling the VPC modules
├── variables.tf         # Global variables (Region, Project Name)
├── .gitignore           # Terraform files to ignore in Git
├── modules/
│   └── vpc/             # The reusable VPC module
│       ├── main.tf
│       ├── variables.tf
│       ├── outputs.tf
│       └── README.md    # Technical documentation for the module
└── README.md            # This project overview
