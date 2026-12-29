resource "aws_instance" "my_ec2_instance" {
# below is the for_each meta-argument wth a map of key-value pairs where the key is the name of the instance and the value is the instance type. This will create three EC2 instances with different instance types based on the map provided.
  for_each = {
    web-server  = "t2.micro"
    app-server  = "t2.small"
    db-server   = "t2.medium"
  }

  ami           = "ami-123456" # use a valid AMI ID for your region
  instance_type = each.value # this will use the instance type from the map

  tags = {
    Name = each.key  # this will use the key from the map as the Name tag and also ec2 instance is created with the key name
  }
}