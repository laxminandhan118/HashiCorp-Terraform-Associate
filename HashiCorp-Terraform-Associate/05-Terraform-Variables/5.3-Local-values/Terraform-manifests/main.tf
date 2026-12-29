# We use the locals block to define local values.
locals {
  environment = "dev"
  project     = "terraform-demo"

  common_tags = {
    Environment = local.environment
    Project     = local.project
    ManagedBy   = "Terraform"
  }
}

/*
- locals – Block used to define local values.
- environment – Name of the local value.
- project – Another local value.
- common_tags – A local value containing a map of tags.
- local.environment – Used to reference a local value.
Important: To reference a local value, we use the local. prefix (singular), not locals..
*/

resource "aws_instance" "web" {
  ami           = "ami-000d209a4fc9822c4" # Amazon Linux 2023 AMI
  instance_type = "t2.micro"

  tags = merge(local.common_tags, {
    Name = "${local.environment}-web-server"
  })
}

resource "aws_s3_bucket" "bucket" {
  bucket = "${local.environment}-${local.project}-bucket-20261212"

  tags = local.common_tags
}


/* Here:
- local.common_tags reuses the common tags.
- local.environment retrieves the environment name.
- local.project retrieves the project name.
- merge() combines two maps into one map.
*/