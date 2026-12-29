
terraform {
  required_version = ">= 1.5.0"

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

data "aws_availability_zones" "available" {
  state = "available"
}

module "vpc" {
  source = "./modules/vpc"

  vpc_cidr = "10.0.0.0/16"

  public_subnet_cidrs = [
    "10.0.1.0/24",
    "10.0.2.0/24"
  ]

  private_subnet_cidrs = [
    "10.0.11.0/24",
    "10.0.12.0/24"
  ]

  azs = slice(data.aws_availability_zones.available.names, 0, 2)
}


module "security" {
  source = "./modules/security"

  vpc_id           = module.vpc.vpc_id
  allowed_ssh_cidr = var.allowed_ssh_cidr
}


module "ec2" {
  source = "./modules/ec2"

  vpc_id            = module.vpc.vpc_id
  public_subnet_id  = module.vpc.public_subnet_ids[0]
  private_subnet_id = module.vpc.private_subnet_ids[0]

  web_sg_id = module.security.web_sg_id
  app_sg_id = module.security.app_sg_id

  instance_type = "t3.micro"
  key_name      = "three-tier-key"
}

module "rds" {
  source = "./modules/rds"

  project_name         = var.project_name
  private_subnet_ids   = module.vpc.private_subnet_ids
  db_security_group_id = module.security.db_sg_id

  db_name     = var.db_name
  db_username = var.db_username
  db_password = var.db_password
}