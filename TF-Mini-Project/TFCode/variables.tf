variable "cidr_block" {
  description = "The CIDR block for the VPC"
  type        = string
}
variable "subnet_cidr" {
  description = "CIDR for subnet"
  type        = list(string)
}