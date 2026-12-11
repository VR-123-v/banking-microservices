
variable "family" {
  description = "ECS task definition family"
  type        = string
}

variable "container_name" {
  description = "Application container name"
  type        = string
}

variable "image_uri" {
  description = "Docker image URI from ECR"
  type        = string
}

variable "execution_role_arn" {
  description = "ECS task execution IAM role ARN"
  type        = string
}

variable "log_group_name" {
  description = "CloudWatch log group name"
  type        = string
}

variable "container_port" {
  description = "Application container port"
  type        = number
  default     = 5000
}

variable "cpu" {
  description = "Fargate task CPU units"
  type        = number
  default     = 512
}

variable "memory" {
  description = "Fargate task memory in MiB"
  type        = number
  default     = 1024
}

variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}
