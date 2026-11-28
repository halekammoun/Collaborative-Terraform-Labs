terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
  profile = "lab"
}

resource "aws_vpc" "vpc-a" {
  cidr_block = "10.0.0.0/16"
  tags = {
    Name = "myvpc-a"
    team = "prod"
  }
}
resource "aws_subnet" "subnet-a" {
  vpc_id     = aws_vpc.vpc-a.id
  cidr_block = "10.0.1.0/24"

  tags = {
    Name = "mysubnet-a"
  }
}

resource "aws_internet_gateway" "gw-a" {
  vpc_id = aws_vpc.vpc-a.id

  tags = {
    Name = "mygw-a"
  }
}
resource "aws_route_table" "rt-a" {
  vpc_id = aws_vpc.vpc-a.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.gw-a.id
  }
  tags = {
    Name = "myrt-a"
  }
}
resource "aws_route_table_association" "rt-associate-a" {
  subnet_id      = aws_subnet.subnet-a.id
  route_table_id = aws_route_table.rt-a.id
}
resource "aws_security_group" "sg-a" {
  name        = "allow_http_and_ssh"
  description = "Allow http and ssh inbound traffic"
  vpc_id      = aws_vpc.vpc-a.id

  tags = {
    Name = "allow-http-and-ssh"
  }
}
resource "aws_vpc_security_group_ingress_rule" "ing1-http-a" {
  security_group_id = aws_security_group.sg-a.id
  cidr_ipv4         = aws_vpc.vpc-a.cidr_block
  from_port         = 80
  ip_protocol       = "tcp"
  to_port           = 80
}
resource "aws_vpc_security_group_ingress_rule" "ing-ssh-a" {
  security_group_id = aws_security_group.sg-a.id
  cidr_ipv4         = aws_vpc.vpc-a.cidr_block
  from_port         = 22
  ip_protocol       = "tcp"
  to_port           = 22
}
data "aws_ami" "ubuntu-a" {
  most_recent = true

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }

  owners = ["099720109477"] # Canonical
}

resource "aws_instance" "ec2-a" {
  ami           = data.aws_ami.ubuntu-a.id
  subnet_id = aws_subnet.subnet-a.id
  instance_type = "t3.micro"
  vpc_security_group_ids = [aws_security_group.sg-a.id]
  tags = {
    Name = "myec2-a"
  }
}
