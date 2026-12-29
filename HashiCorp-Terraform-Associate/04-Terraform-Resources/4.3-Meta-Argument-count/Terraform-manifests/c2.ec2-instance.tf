resource "aws_instance" "my_ec2_instance" {
  ami           = "ami-0c55b159cbfafe1f0"
  instance_type = "t2.micro"
  count         = 3
  tags = {
    Name = "MyEC2Instance-${count.index + 1}" # Here we are using count.index to create unique names for each instance
  }
  
}