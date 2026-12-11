variable "project_name" {
  description = "Banking microservices project name"
  type        = string
}

variable "environment" {
  description = "Deployment environment"
  type        = string
}

variable "vpc_id" {
  description = "Existing VPC ID"
  type        = string
}

variable "private_subnet_ids" {
  description = "Private subnet IDs mapped by Availability Zone"
  type        = map(string)
}

variable "private_route_table_ids" {
  description = "Private route table IDs mapped by Availability Zone"
  type        = map(string)
}

variable "ecs_security_group_id" {
  description = "Existing ECS security group ID"
  type        = string
}