variable "vpc_cidr" {   
    description = "CIDR block for the VPC"
    type        = string
}

variable "subnet_cidr" {
    description = "CIDR block for the subnet"
    type        = list(string)
}

variable "subnet_names" {
    description = "subnet names"
    type = list(string)
    default = [ "PublicSubnet1", "PublicSubnet2" ]
}