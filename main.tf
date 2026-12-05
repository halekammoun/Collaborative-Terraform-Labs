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
