terraform {
  required_version = "~> 1.14.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.34.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

resource "aws_vpc" "gitforgits" {
  cidr_block = "10.30.0.0/16"
  tags = {
    project = "gitforgits"
  }
}

resource "aws_subnet" "workers" {
  vpc_id     = aws_vpc.gitforgits.id
  cidr_block = "10.30.1.0/24"
  tags = {
    project = "gitforgits"
  }
}

output "vpc_id" {
  value = aws_vpc.gitforgits.id
}

output "subnet_id" {
  value = aws_subnet.workers.id
}
