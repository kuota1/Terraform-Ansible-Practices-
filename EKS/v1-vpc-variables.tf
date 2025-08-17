#VPC Name
provider "aws" {
  profile = "default"
  region  = "us-east-1"
}

variable "vpc_name" {
    description = "vpc name"
    type        = string
    default     = "myvpc"
}

variable "vpc_cidr_block" {
    description = "VPC CIDR Block"
    type        = string
    default     = "10.0.0.0/16"
}

variable "vpc_availability_zones" {
    description = "VPC Availability Zones"
    type        = list(string)
    default     = ["us-east-1a"]
}

variable "vpc_public_subnets" {
    description = "VPC Public Subnets"
    type        = list(string)
    default     = ["10.0.101.0/24"]
}

variable "vpc_private_subnets" {
    description = "VPC Private Subnets"
    type        = list(string)
    default     = ["10.0.1.0/24"]
}

variable "vpc_database_subnets" {
    description = "VPC Database Subnets"
    type        = list(string)
    default     = ["10.0.151.0/24"]
}

variable "vpc_create_database_subnet_group" {
    description = "VPC Create Database Subnet Group"
    type        = bool
    default     = true
}

# VPC Create Database Subnet Route Table (True or False)
variable "vpc_create_database_subnet_route_table" {
  description = "VPC Create Database Subnet Route Table"
  type = bool
  default = true   
}

variable "db_username" {
  type        = string
  description = "Usuario de la base de datos"
  sensitive   = true
}

variable "db_password" {
  type        = string
  description = "Contraseña de la base de datos"
  sensitive   = true
}