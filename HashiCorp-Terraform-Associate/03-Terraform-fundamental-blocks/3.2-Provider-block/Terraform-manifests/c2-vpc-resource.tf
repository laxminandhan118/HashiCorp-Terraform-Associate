# In general we will keep all the terraform in one file, and to create the resources we will write them in another file, so we will write sample vpc resource in this file.
resource "aws_vpc" "my_vpc" {
  cidr_block = "10.0.0.0/16"
  tags = {
    "Name" = "myvpc"
  }
}