
output "ecr_repository_url" {
  description = "Banking account service ECR repository URL"
  value       = module.ecr_account_service.repository_url
}

output "ecr_repository_name" {
  description = "ECR repository name"
  value       = module.ecr_account_service.repository_name
}

output "vpc_id" {
  description = "Banking shared VPC ID"
  value       = module.vpc.vpc_id
}

output "vpc_cidr" {
  description = "Banking VPC CIDR"
  value       = module.vpc.vpc_cidr
}

output "internet_gateway_id" {
  description = "VPC Internet Gateway ID"
  value       = module.vpc.internet_gateway_id
}

output "public_subnet_ids" {
  description = "Public subnet IDs"
  value       = module.vpc.public_subnet_ids
}

output "private_subnet_ids" {
  description = "Private subnet IDs"
  value       = module.vpc.private_subnet_ids
}
output "alb_security_group_id" {
  description = "ALB security group ID"
  value       = module.security.alb_security_group_id
}

output "ecs_security_group_id" {
  description = "ECS security group ID"
  value       = module.security.ecs_security_group_id
}

output "ecs_task_execution_role_arn" {
  description = "ECS task execution role ARN"
  value       = module.iam.ecs_task_execution_role_arn
}


output "ecs_cluster_arn" {
  value = module.ecs_cluster.ecs_cluster_arn
}

output "ecs_cluster_name" {
  value = module.ecs_cluster.ecs_cluster_name
}


output "account_service_task_definition_arn" {
  value = module.ecs_task.task_definition_arn
}

output "account_service_log_group" {
  value = module.ecs_task.log_group_name
}
