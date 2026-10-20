resource "aws_vpc" "tfvpc" {
  cidr_block = var.cidr_block

  tags = {
    Name = "mytfvpc"
  }
}

resource "aws_subnet" "tfsubnet" {
  count = length(var.subnet_cidr)
  vpc_id     = aws_vpc.tfvpc.id
  cidr_block = var.subnet_cidr[count.index]
  availability_zone   = data.aws_availability_zones.available.names[count.index]
  map_public_ip_on_launch = true

  tags = {
    Name = var.subnet_names[count.index]
  }

}

#IG
resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.tfvpc.id

  tags = {
    Name = "myigw"
  }
}

#RT
resource "aws_route_table" "rt" {
  vpc_id = aws_vpc.tfvpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }

  tags = {
    Name = "myrt"
  }
}

#RT association
resource "aws_route_table_association" "rta" {
  count = length(var.subnet_cidr)
  subnet_id      = aws_subnet.tfsubnet[count.index].id
  route_table_id = aws_route_table.rt.id
}

