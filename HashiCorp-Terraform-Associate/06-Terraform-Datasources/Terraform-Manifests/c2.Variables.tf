/*
Commenting this variable block because we are using the data source to get the latest Amazon Linux 2023 AMI ID. If you want to use a specific AMI ID, you can uncomment this variable block and provide the AMI ID as the default value or while running the terraform commands using the -var flag.
variable "ec2_ami_id" {
  description = "AMI ID of the Ec2 instance"
  type        = string
  default     = "ami-000d209a4fc9822c4" # Amazon Linux 2023 AMI 
}
*/

variable "ec2_instance_type" {
  description = "Instance type of the Ec2 instance"
  type        = string
  default     = "t2.micro"
  # If you don't mention the default value of a variable, then you will have to provide the value of this variable while running the Terraform code or while running the terraform apply command.
}

variable "ec2_key_name" {
  description = "Key name of the Ec2 instance"
  type        = string
  default     = "terraform-key" # Make sure to create this key in your AWS account before running the Terraform code
}

# you can also provide the variable while running terraform commands using the -var flag. For example, you can provide the value of the ec2_ami_id variable while running the terraform apply command as follows:
# terraform apply -var "ec2_ami_id=ami-000d209a4fc9822c4" -var "ec2_instance_type=t2.micro" -var "ec2_key_name=terraform-key"