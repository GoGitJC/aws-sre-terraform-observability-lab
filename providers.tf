terraform {
  required_version = ">= 1.6.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  # Optional: uncomment after creating an S3 bucket + DynamoDB table for remote state.
  # backend "s3" {
  #   bucket         = "your-terraform-state-bucket"
  #   key            = "aws-sre-terraform-observability-lab/terraform.tfstate"
  #   region         = "us-east-1"
  #   dynamodb_table = "terraform-locks"
  #   encrypt        = true
  # }
}

provider "aws" {
  region = var.aws_region
}
