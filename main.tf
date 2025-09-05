

terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "6.9.0"
    }
    random = {
      source = "hashicorp/random"
      version = "3.7.2"
    }
  }
}

provider "aws" {
  region = "ap-south-1"
}

resource "random_id" "rand_id" {
    byte_length = 9
  
}

resource "aws_s3_bucket" "block-s3" {
    bucket = "tf-cloud-${random_id.rand_id.hex}"
  
}

