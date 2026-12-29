resource "aws_instance" "my_ec2_instance" {
  ami                    = var.ec2_ami_id
  instance_type          = var.ec2_instance_type
  key_name               = var.ec2_key_name
  count                  = terraform.workspace == "default" ? 2 : 1 # This line uses a conditional expression to determine the number of EC2 instances to create based on the current Terraform workspace. If the workspace is "default", it will create 2 instances; otherwise, it will create 1 instance.
  # In general default workspace is used for production environment, because default workspace can't be deleted. and we will create another workspace for dev environment, if the workspace is not default then the number of instances will be 1, if it is default for production the number of instances will be 2.
  user_data              = file("Apache-install.sh")
  tags = {
    Name = "My-${terraform.workspace}-EC2Instance-${count.index + 1}" # This line sets the Name tag for the EC2 instance. It uses the current Terraform workspace and the instance index (count.index) to create a unique name for each instance. The count.index starts from 0, so we add 1 to it to make it more human-readable.
  }

}