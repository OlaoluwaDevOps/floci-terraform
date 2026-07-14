# OLAETPTECH Terraform with floci

Production-grade AWS infrastructure provisioned with
Terraform and tested locally using Floci AWS emulator.

## Architecture
Internet → ALB (Public Subnet) → ECS Fargate (Private Subnet)

├── Frontend (Nginx)

└── Backend (Node.js)

ECR → stores Docker images

S3  → stores Terraform state

## Infrastructure Components
- VPC with public and private subnets
- Internet Gateway for public subnet
- NAT Gateway for private subnet outbound traffic
- Application Load Balancer in public subnet
- ECS Fargate cluster in private subnet
- ECR repositories for Docker images
- S3 bucket for Terraform remote state
- IAM roles with least-privilege policies
- Security Groups controlling traffic flow

## Tech Stack
Terraform | Floci | Docker | AWS ECS | AWS ECR
AWS ALB | AWS VPC | Node.js | Nginx

## How to Run
# Start Floci
docker run -d -p 4566:4566 floci/floci:latest

# Create state bucket
aws --endpoint-url=http://localhost:4566 s3 mb s3://vigourtech-terraform-state

# Initialize Terraform
tflocal init

# Preview changes
tflocal plan

# Apply infrastructure
tflocal apply

# Destroy when done
tflocal destroy