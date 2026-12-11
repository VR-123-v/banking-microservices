
variable "project_name" {
  description = "Project name"
  type        = string
}

variable "environment" {
  description = "Environment name"
  type        = string
}

variable "ecs_cluster_name" {
  description = "ECS cluster name"
  type        = string
}

variable "ecs_service_name" {
  description = "ECS service name"
  type        = string
}

variable "blue_target_group_name" {
  description = "Name of the blue ALB target group"
  type        = string
}

variable "green_target_group_name" {
  description = "Name of the green ALB target group"
  type        = string
}

variable "production_listener_arn" {
  description = "Production ALB listener ARN"
  type        = string
}

variable "test_listener_arn" {
  description = "Optional test listener ARN"
  type        = string
  default     = ""
}

variable "deployment_config_name" {
  description = "CodeDeploy ECS deployment configuration"
  type        = string
  default     = "CodeDeployDefault.ECSAllAtOnce"
}

variable "termination_wait_time" {
  description = "Minutes to retain the old task set after successful deployment"
  type        = number
  default     = 5
}
