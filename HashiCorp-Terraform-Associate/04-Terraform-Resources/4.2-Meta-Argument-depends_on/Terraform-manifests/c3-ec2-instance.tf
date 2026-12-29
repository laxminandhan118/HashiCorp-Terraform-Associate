resource "aws_instance" "my-ec2_instance" {
  ami           = "ami-000d209a4fc9822c4"
  instance_type = "t2.micro"
  subnet_id     = aws_subnet.my-subnet.id
  user_data    = file("apache_install.sh")
  # If you want to use the user_data directly in the resource, you can uncomment the below lines and comment the above line
  /*user_data = <<-EOF
    #!/bin/bash
    sudo yum update -y
    sudo yum install httpd -y
    sudo systemctl enable httpd
    sudo systemctl start httpd
    echo "<h1>Welcome to StackSimplify ! AWS Infra created using Terraform in us-east-1 Region</h1>" > /var/www/html/index.html
    EOF
    */
  tags = {
    Name = "MyEC2Instance"
  }
  
}