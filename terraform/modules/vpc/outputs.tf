
output "vpc_id" {
  description = "VPC ID"
  value       = aws_vpc.this.id
}

output "vpc_cidr" {
  description = "VPC CIDR"
  value       = aws_vpc.this.cidr_block
}

output "internet_gateway_id" {
  description = "Internet Gateway ID"
  value       = aws_internet_gateway.this.id
}

output "public_subnet_ids" {
  description = "Public subnet IDs mapped by Availability Zone"
  value = {
    for az, subnet in aws_subnet.public : az => subnet.id
  }
}

output "private_subnet_ids" {
  description = "Private subnet IDs mapped by Availability Zone"
  value = {
    for az, subnet in aws_subnet.private : az => subnet.id
  }
}

output "private_route_table_ids" {
  description = "Private route table IDs mapped by Availability Zone"

  value = {
    for az, route_table in aws_route_table.private :
    az => route_table.id
  }
}