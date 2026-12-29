# Terraform Block
terraform {
  required_version = ">= 1.4"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 4.0"
    }
  }
  /*
  If you want to store the seperate state file for each workspaces remotely in an S3 bucket, you can uncomment the below backend block.

  # Backend block for the remote state configuration. This block is used to configure the backend for storing the Terraform state file remotely in an S3 bucket.
  backend "s3" {
  bucket         = "terraform-remote-state-bucket-2024"
  key            = "terraform.tfstate"
  region         = "us-east-1"
  # Below is the configuration for the DyanamoDB table that will be used for state locking. This is an optional configuration, but it is recommended to use it to prevent concurrent modifications to the state file.
  # dynamodb_table = "terraform-lock-table" this is used for older versions of terraform, in the latest version of terraform, the dynamodb_table is not used for state locking it is deprecated, we can directly use the S3 bucket for state locking.
  use_lockfile     = true
  }

  */
}

# Provider Block
provider "aws" {
  region  = "us-east-1"
  profile = "default"
}


/*
Note-1:  AWS Credentials Profile (profile = "default") can be configured on your local desktop terminal while configuring the aws cli using the command "aws configure"
it will be stored in the file $HOME/.aws/credentials
*/