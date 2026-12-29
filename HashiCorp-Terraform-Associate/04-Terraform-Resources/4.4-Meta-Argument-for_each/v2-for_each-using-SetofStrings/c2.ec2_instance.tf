resource "aws_instance" "my_ec2_instance" {
  for_each = toset(["web", "app", "database"])

  ami           = "ami-123456"  # Use a valid AMI ID for your region
  instance_type = "t2.micro"

  tags = {
    Name = each.key # this will set the Name tag and the server name to the value of each.key (web, app, database), so three servers will be created with the names web, app, and database.
  }
}