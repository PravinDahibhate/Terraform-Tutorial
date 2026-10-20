output "instances" {
  value = aws_instance.ec2_instance_name.*.id
}