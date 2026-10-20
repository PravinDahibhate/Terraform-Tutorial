resource "aws_instance" "ec2_instance_tf" {
  ami                    = var.ami
  instance_type          = var.instance_type
  subnet_id              = var.subnet_id
  vpc_security_group_ids = [aws_security_group.sg_tf.id]

  provisioner "local-exec" {
    command = "echo ${aws_instance.ec2_instance_tf.public_ip} >> /public_ip.txt"
  }

  tags = {
    Name = "ec2-instance-terraform"
  }
}

resource "aws_security_group" "sg_tf" {
  name        = "tfsg"
  description = "Security group for Terraform EC2 instance"


  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

