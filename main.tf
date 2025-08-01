provider "aws" {
  region = ""    # add required region
  access_key = ""    # add access key
  secret_key = ""  #add the secret key
}

module "vpc" {
  source               = "./modules/vpc"
  project              = var.project
  vpc_cidr             = var.vpc_cidr
  azs                  = var.azs
  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
}

module "sg" {
  source            = "./modules/sg"
  project           = var.project
  vpc_id            = module.vpc.vpc_id

  # Replace with actual allowed CIDR blocks (e.g., your IP for SSH)
  ssh_cidr_blocks   = ["0.0.0.0/32"]
  http_cidr_blocks  = ["0.0.0.0/0"]
}

