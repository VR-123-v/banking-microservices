
output "codedeploy_application_name" {
  description = "CodeDeploy application name"
  value       = aws_codedeploy_app.ecs.name
}

output "codedeploy_deployment_group_name" {
  description = "CodeDeploy deployment group name"
  value       = aws_codedeploy_deployment_group.ecs.deployment_group_name
}

output "codedeploy_service_role_arn" {
  description = "CodeDeploy IAM service role ARN"
  value       = aws_iam_role.codedeploy.arn
}
