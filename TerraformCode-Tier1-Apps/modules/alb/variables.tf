variable "sg_id" {
  description = "sg id for application load balancer"
}
variable "subnets" {
  description = "subnets for application load balancer"
  type        = list(string)
}

variable "vpc_id" {
  description = "VPC ID for application load balancer"
  type        = string
}

variable "instances" {
  description = "EC2 instances id for target group attachment"
  type        = list(string)
}