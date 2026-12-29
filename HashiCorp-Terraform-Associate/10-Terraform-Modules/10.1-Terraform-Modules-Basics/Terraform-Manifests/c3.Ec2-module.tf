module "ec2_instance" {
  source  = "terraform-aws-modules/ec2-instance/aws"
  version = "~> 6.0"

  name          = "my-ec2-instance"
  count         = 1
  ami           = var.ec2_ami_id
  instance_type = var.ec2_instance_type
  key_name      = var.ec2_key_name # Replace with your key pair name
  monitoring    = true
  subnet_id     = "subnet-064889cf309ecc9bd" # Replace with your subnet ID
  user_data     = file("apache-install.sh") # Path to your user data script

  tags = {
    Name        = "my-ec2-instance"
    Terraform   = "true"
    Environment = "dev"
  }
}