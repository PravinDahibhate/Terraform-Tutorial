variable "cidr_block" {
  description = "The CIDR block for the VPC"
  type        = string
}

variable "subnet_cidr" {
    description = "CIDR for subnet"
    type = list(string)
}

variable "subnet_names" {
    description = "Names for subnets"
    type = list(string)
    default = ["pubsubnet-1", "pubsubnet-2"]
}