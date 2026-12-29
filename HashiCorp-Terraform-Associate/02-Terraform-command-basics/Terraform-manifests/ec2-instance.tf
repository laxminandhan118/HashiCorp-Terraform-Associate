# Terraform Settings Block 
terraform {
    required_providers {
        aws = {
            source = "hashicorp/aws"
        }

    }
}

# Provider Block
provider "aws" {
    profile = "default" # Aws default credentials which are stored in your local computer $Home/.aws/credentials after the aws cli configuration. You can also use the environment variables to set the credentials.
    region  = "us-east-1"
}

# Resource block 

resource "aws_instance" "ec2_demo" {
    ami            = "ami-0aacbf72109c53c0c"
    instance_type  = "t2.micro"

}