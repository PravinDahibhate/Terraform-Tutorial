variable "sg_id" {
    description = "The ID of the security group"
    type        = string
}

variable "subnets" {
    description = "The ID of the subnet"
    type        = list(string)
}

variable "ec2_name" {
    description = "The name of the EC2 instance"
    type        = list(string)
    default     = ["ec2-1", "ec2-2"]

}