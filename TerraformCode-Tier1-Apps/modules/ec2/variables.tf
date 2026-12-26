variable "sg_id" {
    description = "The ID of the security group to associate with the EC2 instance"
}

variable "subnets" {
    description = "The ID of the subnet where the EC2 instance will be launched"
    type = list(string)
}

variable "ec2_names" {
    description = "Number of EC2 instances to launch"
    type        = list(string)
    default     = ["webserver1", "webserver2"]
}