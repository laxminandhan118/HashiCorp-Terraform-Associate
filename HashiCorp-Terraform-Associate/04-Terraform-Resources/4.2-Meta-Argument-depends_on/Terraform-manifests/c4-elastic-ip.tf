resource "aws_eip" "my-eip" {
  instance = aws_instance.my-ec2_instance.id
  domain = "vpc"
  # below is the meta argument that ensures the EIP is created after the Internet gateway is created. This is important because the EIP needs to be associated with a resource that is already created.
  depends_on = [aws_internet_gateway.my-igw]
}
