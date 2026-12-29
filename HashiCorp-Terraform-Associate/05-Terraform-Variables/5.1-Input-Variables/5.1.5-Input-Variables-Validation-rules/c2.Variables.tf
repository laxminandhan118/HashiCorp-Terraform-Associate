variable "ec2_ami_id" {
  description = "AMI ID of the Ec2 instance"
  type        = string
  default     = "ami-000d209a4fc9822c4" # Amazon Linux 2023 AMI 
  validation {
    condition = length(var.ec2_ami_id) > 4 && substr(var.ec2_ami_id, 0, 4) == "ami-"
    error_message = "The ec2_ami_id value must be a valid AMI id, starting with \"ami-\"."
  }
}

variable "ec2_key_name" {
  description = "Key name of the Ec2 instance"
  type        = string
  default     = "terraform-key" # Make sure to create this key in your AWS account before running the Terraform code
}

variable "ec2_instance_type" {
  description = "Instance type of the Ec2 instance"
  type        = map(string)
  default = {
    "small-apps"  = "t3.small"
    "medium-apps" = "t3.medium"
    "large-apps"  = "t3.large"
  }
}

variable "ec2_instance_tags" {
  description = "Tags for the Ec2 instance"
  type        = map(string)
  default = {
    "Environment" = "Dev"
    "Owner"       = "Laxminandhan"
  }
}