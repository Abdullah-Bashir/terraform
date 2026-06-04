terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# Default provider (EU)
provider "aws" {
  region = "eu-north-1"
}

# Mumbai provider (aliased)
provider "aws" {
  alias  = "mumbai"
  region = "ap-south-1"
}


# Bucket in EU (default provider)
resource "aws_s3_bucket" "my_bucket" {
  bucket = "abdullah-terraform-bucket-9870"

  tags = {
    Name = "My Terraform Bucket EU"
  }
}

# Bucket in Mumbai (uses alias provider)
resource "aws_s3_bucket" "my_bucket_2" {
  bucket   = "abdullah-terraform-bucket-v3"

  provider = aws.mumbai   # 👈 important

  tags = {
    Name = "My Terraform Bucket Mumbai"
  }
}