output "endpoint_security_group_id" {
  description = "VPC endpoint security group ID"
  value       = aws_security_group.endpoints.id
}

output "ecr_api_endpoint_id" {
  description = "ECR API endpoint ID"
  value       = aws_vpc_endpoint.ecr_api.id
}

output "ecr_dkr_endpoint_id" {
  description = "ECR Docker endpoint ID"
  value       = aws_vpc_endpoint.ecr_dkr.id
}

output "s3_endpoint_id" {
  description = "S3 Gateway endpoint ID"
  value       = aws_vpc_endpoint.s3.id
}

output "logs_endpoint_id" {
  description = "CloudWatch Logs endpoint ID"
  value       = aws_vpc_endpoint.logs.id
}