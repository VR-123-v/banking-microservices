# ==========================================
# ECR MODULE
# ==========================================

module "ecr_account_service" {
  source = "../../modules/ecr"

  name            = "banking/account-service"
  max_image_count = 20
}

# ==========================================
# VPC MODULE
# ==========================================

module "vpc" {
  source = "../../modules/vpc"

  project_name = var.project_name
  environment  = var.environment

  vpc_cidr = var.vpc_cidr

  availability_zones = var.availability_zones

  public_subnet_cidrs  = var.public_subnet_cidrs
  private_subnet_cidrs = var.private_subnet_cidrs
}

module "security" {
  source = "../../modules/security"

  project_name = var.project_name
  environment  = var.environment
  vpc_id       = module.vpc.vpc_id
  app_port     = 5000
}

module "iam" {
  source = "../../modules/iam"

  project_name = var.project_name
  environment  = var.environment
}


module "vpc_endpoints" {
  source = "../../modules/vpc-endpoints"

  project_name = var.project_name
  environment  = var.environment
  vpc_id       = module.vpc.vpc_id

  private_subnet_ids = module.vpc.private_subnet_ids

  private_route_table_ids = module.vpc.private_route_table_ids

  ecs_security_group_id = module.security.ecs_security_group_id
}


module "ecs_cluster" {
  source = "../../modules/ecs-cluster"

  cluster_name = "banking-microservices-shared-ecs"
}


module "ecs_task" {
  source = "../../modules/ecs-task"

  family         = "banking-account-service"
  container_name = "account-service"

  image_uri = "725423737843.dkr.ecr.us-east-1.amazonaws.com/banking/account-service:v1"

  execution_role_arn = module.iam.ecs_task_execution_role_arn

  log_group_name = "/banking-microservices/ecs/account-service"

  container_port = 5000
  cpu            = 512
  memory         = 1024
  aws_region     = "us-east-1"
}
# ==========================================
# APPLICATION LOAD BALANCER MODULE
# ==========================================

module "alb" {
  source = "../../modules/alb"

  project_name = var.project_name
  environment  = var.environment

  vpc_id = module.vpc.vpc_id

  public_subnet_ids = values(module.vpc.public_subnet_ids)

  alb_security_group_id = module.security.alb_security_group_id

  container_port = 5000
}

module "ecs_service" {
  source = "../../modules/ecs-service"

  project_name = var.project_name
  environment  = var.environment

  cluster_arn         = module.ecs_cluster.ecs_cluster_arn
  task_definition_arn = module.ecs_task.task_definition_arn

  private_subnet_ids = values(module.vpc.private_subnet_ids)

  ecs_security_group_id = module.security.ecs_security_group_id

  blue_target_group_arn  = module.alb.blue_target_group_arn
  green_target_group_arn = module.alb.green_target_group_arn

  container_name = "account-service"
  container_port = 5000

  desired_count = 2
}

module "cloudwatch" {
  source = "../../modules/cloudwatch"

  project_name = var.project_name
  environment  = var.environment

  ecs_cluster_name = module.ecs_cluster.ecs_cluster_name
  ecs_service_name = module.ecs_service.ecs_service_name

  alb_arn_suffix               = module.alb.alb_arn_suffix
  blue_target_group_arn_suffix = module.alb.blue_target_group_arn_suffix

  desired_count    = 2
  cpu_threshold    = 80
  memory_threshold = 80

  # Optional: enter an email address to receive alarm notifications.
  notification_email = ""
}

module "codedeploy" {
  source = "../../modules/codedeploy"

  project_name = var.project_name
  environment  = var.environment

  ecs_cluster_name = module.ecs_cluster.ecs_cluster_name
  ecs_service_name = module.ecs_service.ecs_service_name

  blue_target_group_name  = module.alb.blue_target_group_name
  green_target_group_name = module.alb.green_target_group_name

  production_listener_arn = module.alb.http_listener_arn

  # Test listener will be added in a later step.
  test_listener_arn = ""

  deployment_config_name = "CodeDeployDefault.ECSAllAtOnce"
  termination_wait_time  = 5
}