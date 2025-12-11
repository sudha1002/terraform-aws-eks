terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "5.84.0"
    }
  }

  backend "s3" {
    bucket = "expense-infra-jenkins-bucket"
    key    = "expense-dev-eks-bastion" # you should have unique keys with in the bucket, same key should not be used in other repos or tf projects
    region = "us-east-1"
    dynamodb_table = "expense-infra-dynamodb"
  }
}

provider "aws" {
  # Configuration options
  region = "us-east-1"
}