output "vpc_id" {
  value       = aws_vpc.portfolio_vpc.id
  description = "The ID of the custom VPC"
}

output "public_subnet_id" {
  value       = aws_subnet.public_subnet.id
  description = "The ID of the public subnet"
}