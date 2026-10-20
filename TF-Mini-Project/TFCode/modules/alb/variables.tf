variable "sg_id" {
    description = "The ID of the Security Group"
    type        = string
}

variable "subnet_ids" {
    description = "List of subnet IDs"
    type        = list(string)
}

variable "vpc_id" {
    description = "The ID of the VPC"
    type        = string
}

variable "instances" {
    description = "List of instance IDs to attach to the target group"
    type        = list(string)
}