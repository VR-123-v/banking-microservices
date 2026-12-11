variable "project_name" {
  description = "Project name"
  type        = string
}

variable "environment" {
  description = "Deployment environment"
  type        = string
}

variable "cluster_arn" {
  description = "ECS cluster ARN"
  type        = string
}

variable "task_definition_arn" {
  description = "ECS task definition ARN"
  type        = string
}

variable "private_subnet_ids" {
  description = "Private subnet IDs for ECS tasks"
  type        = list(string)
}

variable "ecs_security_group_id" {
  description = "Security group attached to ECS tasks"
  type        = string
}

variable "blue_target_group_arn" {
  description = "Blue ALB target group ARN"
  type        = string
}

variable "container_name" {
  description = "Container name from the ECS task definition"
  type        = string
  default     = "account-service"
}

variable "container_port" {
  description = "Application container port"
  type        = number
  default     = 5000
}

variable "desired_count" {
  description = "Number of ECS tasks"
  type        = number
  default     = 2
}

variable "green_target_group_arn" {
  description = "Green ALB target group ARN"
  type        = string
}