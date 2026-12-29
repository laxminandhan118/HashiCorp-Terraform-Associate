#! /bin/bash
sudo yum update -y
sudo yum install -y httpd
sudo service httpd start  
sudo systemctl enable httpd
echo "<h1>Welcome to laxminandhan terraform associate training ! AWS Infra created using Terraform in us-east-1 Region</h1>" > /var/www/html/index.html