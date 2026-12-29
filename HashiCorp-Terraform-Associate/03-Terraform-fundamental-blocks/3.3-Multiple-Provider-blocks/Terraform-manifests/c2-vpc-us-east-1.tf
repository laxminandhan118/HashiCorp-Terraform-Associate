# This resource block will use default provider block configuration, in which alias is not mentioned, Therefore, the resource will be created in the us-east-1 region
resource "aws_vpc" "my_vpc" {
  cidr_block = "10.0.0.0/16"
  tags = {
    "Name" = "myvpc"
  }
}
