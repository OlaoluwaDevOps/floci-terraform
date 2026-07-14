output "cluster_name"     { value = aws_ecs_cluster.main.name }
output "backend_service"  { value = aws_ecs_service.backend.name }
output "frontend_service" { value = aws_ecs_service.frontend.name }