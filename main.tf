terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region                      = var.aws_region
  access_key                  = "test"
  secret_key                  = "test"
  skip_credentials_validation = true
  skip_metadata_api_check     = true
  skip_requesting_account_id  = true

  endpoints {
    s3             = "http://localhost:4566"
    ec2            = "http://localhost:4566"
    ecs            = "http://localhost:4566"
    ecr            = "http://localhost:4566"
    iam            = "http://localhost:4566"
    elbv2          = "http://localhost:4566"
    cloudwatch     = "http://localhost:4566"
    cloudwatchlogs = "http://localhost:4566"
  }
}

# S3 Bucket for Terraform State
resource "aws_s3_bucket" "terraform_state" {
  bucket = "vigourtech-terraform-state"
  tags   = { Name = "Terraform State Bucket" }
}

resource "aws_s3_bucket_versioning" "terraform_state" {
  bucket = aws_s3_bucket.terraform_state.id
  versioning_configuration {
    status = "Enabled"
  }
}

# VPC Module
module "vpc" {
  source              = "./modules/vpc"
  project_name        = var.project_name
  vpc_cidr            = var.vpc_cidr
  public_subnet_cidr  = var.public_subnet_cidr
  private_subnet_cidr = var.private_subnet_cidr
  aws_region          = var.aws_region
}

# Security Module
module "security" {
  source       = "./modules/security"
  project_name = var.project_name
  vpc_id       = module.vpc.vpc_id
}

# ECR Module
module "ecr" {
  source       = "./modules/ecr"
  project_name = var.project_name
}

# ALB Module
module "alb" {
  source           = "./modules/alb"
  project_name     = var.project_name
  vpc_id           = module.vpc.vpc_id
  public_subnet_id = module.vpc.public_subnet_id
  alb_sg_id        = module.security.alb_sg_id
}

# ECS Module
module "ecs" {
  source            = "./modules/ecs"
  project_name      = var.project_name
  aws_region        = var.aws_region
  private_subnet_id = module.vpc.private_subnet_id
  ecs_sg_id         = module.security.ecs_sg_id
  backend_tg_arn    = module.alb.backend_tg_arn
  frontend_tg_arn   = module.alb.frontend_tg_arn
  backend_image     = "localhost:5100/olaetptech-backend:latest"
  frontend_image    = "localhost:5100/olaetptech-frontend:latest"
}