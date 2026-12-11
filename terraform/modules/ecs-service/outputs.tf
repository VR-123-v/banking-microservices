output "ecs_service_name" {
  description = "ECS service name"
  value       = aws_ecs_service.this.name
}

output "ecs_service_arn" {
  description = "ECS service ARN"
  value       = aws_ecs_service.this.id
}

output "ecs_service_cluster" {
  description = "ECS cluster associated with the service"
  value       = aws_ecs_service.this.cluster
}