terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "ap-south-1"   # Mumbai
}

resource "aws_instance" "example" {
  ami           = "ami-0cca134ec43cf708f"   # Amazon Linux 2023 (Mumbai)
  instance_type = "t2.micro"

  tags = {
    Name = "MySimpleInstance"
  }
}

