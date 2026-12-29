resource "aws_instance" "my_ec2_instance" {
  ami                    = var.ec2_ami_id
  instance_type          = var.ec2_instance_type[0] # Accessing the first element of the list from variables file.
  key_name               = var.ec2_key_name
  user_data              = <<-EOF
    #!/bin/bash
    sudo yum update -y
    sudo yum install httpd -y
    sudo systemctl enable httpd
    sudo systemctl start httpd
    echo "<h1>Welcome to Laxminandhan Terraform practise ! AWS Infra created using Terraform in us-east-1 Region</h1>" > /var/www/html/index.html
    EOF
  tags = {
    Name = "MyEC2Instance"
  }

}