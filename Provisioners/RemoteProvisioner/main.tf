resource "aws_instance" "ec2_instance_tf" {
  ami                    = var.ami
  instance_type          = var.instance_type
  subnet_id              = var.subnet_id
  vpc_security_group_ids = [aws_security_group.sg_tf.id]
  key_name               = aws_key_pair.my_key.key_name

  provisioner "remote-exec" {
    inline = [
      "touch /home/ec2-user/happy_learning.txt",
      "echo 'Hello, this is a test file created by Terraform provisioner, happy learning!' >> /home/ec2-user/happy_learning.txt"
    ]
  }

  connection {
    type        = "ssh"
    user        = "ec2-user"
    private_key = file("C:/Users/pravi/.ssh/id_rsa")
    host        = self.public_ip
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

resource "aws_key_pair" "my_key" {
  key_name   = "id_rsa"
  public_key = file("C:/Users/pravi/.ssh/id_rsa.pub")
}