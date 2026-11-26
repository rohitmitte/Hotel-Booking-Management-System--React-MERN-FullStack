terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = var.region
}

variable "region" {
  type    = string
  default = "ap-south-2"
}

resource "aws_ecr_repository" "hotel" {
  name                 = "hotel-booking"
  image_tag_mutability = "MUTABLE"

  image_scanning_configuration {
    scan_on_push = true
  }

  tags = {
    Project = "hotel-booking-devops"
  }
}

output "repository_url" {
  value = aws_ecr_repository.hotel.repository_url
}
