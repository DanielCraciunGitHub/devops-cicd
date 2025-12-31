terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.100.0"
    }
  }

  required_version = ">= 1.2"
}

provider "aws" {
  region  = var.region
  profile = var.profile
}

resource "aws_s3_bucket" "cicd_bucket" {
  bucket = "cicd-bucket-${var.profile}"

  tags = {
    Name        = "Cicd bucket"
    Environment = "Dev"
  }
}

resource "aws_ecr_repository" "cicd_repository" {
  name                 = "cicd-repository-${var.profile}"
  image_tag_mutability = "MUTABLE"

  image_scanning_configuration {
    scan_on_push = false # Pfft, who cares about security?
  }
}
