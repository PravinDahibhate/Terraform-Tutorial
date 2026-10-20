output "vpc_id" {
    value = aws_vpc.tfvpc.id
}

output "subnet_ids" {
    value = aws_subnet.tfsubnet[*].id
}