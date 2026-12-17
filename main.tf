terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.73.0"
    }
  }
}

provider "aws" {
  profile = "terraform-lab"
  region  = "us-east-1"
}


resource "aws_vpc" "my_vpc_D" {

  cidr_block = "10.0.0.0/16"
  tags = {
    Name = "vpc_D"
  }
}

resource "aws_subnet" "my_subnet_D" {
  vpc_id     = aws_vpc.my_vpc_D.id
  cidr_block = "10.0.1.0/24"

  tags = {
    Name = "subnet_D"
  }
}

resource "aws_internet_gateway" "gw" {
  vpc_id = aws_vpc.my_vpc_D.id

  tags = {
    Name = "igw_D"
  }
}

resource "aws_route_table" "public_route_table" {
  vpc_id = aws_vpc.my_vpc_D.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.gw.id
  }

  tags = {
    Name = "route_table_D"
  }
}

resource "aws_route_table_association" "public_association" {
  subnet_id      = aws_subnet.my_subnet_D.id
  route_table_id = aws_route_table.public_route_table.id
}


resource "aws_security_group" "security_group_D" {
  name        = "security_group_D"
  description = "allows HTTP and SSH inbound traffic from the internet"
  vpc_id      = aws_vpc.my_vpc_D.id

  tags = {
    Name = "security_group_D"
  }
}

resource "aws_vpc_security_group_ingress_rule" "allow_http" {
  security_group_id = aws_security_group.security_group_D.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 80
  ip_protocol       = "tcp"
  to_port           = 80
}

resource "aws_vpc_security_group_ingress_rule" "allow_ssh" {
  security_group_id = aws_security_group.security_group_D.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 22
  ip_protocol       = "tcp"
  to_port           = 22
}

resource "aws_vpc_security_group_egress_rule" "allow_all_ipv4" {
  security_group_id = aws_security_group.security_group_D.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}


data "aws_ami" "ubuntu_D" {
  most_recent = true
  owners      = ["099720109477"]

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

resource "aws_instance" "ec2_D" {
  ami                         = data.aws_ami.ubuntu_D.id
  instance_type               = "t3.micro"
  subnet_id                   = aws_subnet.my_subnet_D.id
  vpc_security_group_ids      = [aws_security_group.security_group_D.id]
  associate_public_ip_address = true

  tags = {
    Name = "CIM-D-ec2"
  }
}

output "ec2_D_public_ip" {
  value = aws_instance.ec2_D.public_ip
}