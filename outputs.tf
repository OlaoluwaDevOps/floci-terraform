output "vpc_id" {
  description = "VPC ID"
  value       = module.vpc.vpc_id
}

output "alb_dns_name" {
  description = "Access your app at this URL"
  value       = module.alb.alb_dns_name
}

output "ecr_backend_url" {
  description = "ECR Backend Repository URL"
  value       = module.ecr.backend_repo_url
}

output "ecr_frontend_url" {
  description = "ECR Frontend Repository URL"
  value       = module.ecr.frontend_repo_url
}

output "ecs_cluster" {
  description = "ECS Cluster Name"
  value       = module.ecs.cluster_name
}