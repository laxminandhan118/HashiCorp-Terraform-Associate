terraform {
    required_version = ">=1.0.0"
    required_providers {
      aws = {
        source = "hashicorp/aws"
        version = ">= 5.0"
      }
    }
}

provider "aws" {
    region  = "us-east-1"
    profile = "default"
}

provider "aws" {
    alias   = "us-east-2"
    region  = "us-east-2"
    profile = "default"
}