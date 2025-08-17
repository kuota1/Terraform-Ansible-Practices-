#create vpc terraform module
module "vpc" {
    source   = "terraform-aws-modules/vpc/aws"
    version  = "5.19.0"

# VPC Basic Details
name            = var.vpc_name
cidr            = var.vpc_cidr_block   
azs             = var.vpc_availability_zones
public_subnets  = var.vpc_public_subnets
private_subnets = var.vpc_private_subnets

# Database Subnets
database_subnets = var.vpc_database_subnets
create_database_subnet_group = var.vpc_create_database_subnet_group 
create_database_subnet_route_table = var.vpc_create_database_subnet_route_table

enable_dns_support = true
enable_dns_hostnames = true

public_subnet_tags = {
    Type = "Public Subnets"
  }
  private_subnet_tags = {
    Type = "Private Subnets"
  }  
  database_subnet_tags = {
    Type = "Private Database Subnets"
  }
}
output "vpc_id" {
  value       = module.vpc.vpc_id
  description = "VPC ID creado por el módulo"
}
