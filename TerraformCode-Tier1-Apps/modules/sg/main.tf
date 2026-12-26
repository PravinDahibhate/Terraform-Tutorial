resource "aws_security_group" "sg" {
 name = "sg"
 description = "Security group for HTTP and SSH"
 vpc_id = var.vpc_id
 
 # Ingress Rules (Inbound Traffic)
 ingress {
   description = "Allow HTTP traffic"
   from_port = 80
   to_port = 80
   protocol = "tcp"
   cidr_blocks = ["0.0.0.0/0"]
 }
 ingress {
   description = "Allow SSH traffic"
   from_port = 22
   to_port = 22
   protocol = "tcp"
   cidr_blocks = ["0.0.0.0/0"]
 }
 # Egress Rules (Outbound Traffic)
 egress {
   from_port = 0
   to_port = 0
   protocol = "-1" # Allow all protocols
   cidr_blocks = ["0.0.0.0/0"]
 }
 tags = {
   Name = "TF_Security_Group"
 }
}