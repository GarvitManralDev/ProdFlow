output "vpc_id" {
    description = "VPC ID"
    value = aws_vpc.network.id
}

output "private_subnet_ids" {
    description = "Private subnets: app servers and the database"
    value = aws_subnet.private[*].id
}
