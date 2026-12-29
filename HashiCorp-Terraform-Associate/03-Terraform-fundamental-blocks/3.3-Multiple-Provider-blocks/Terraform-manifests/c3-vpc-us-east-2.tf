/* This below resource block will use the second provider configuration, which has the alias specified. 
Therefore, the resource will be created in the us-east-2 region using the second provider configuration.
*/

resource "aws_vpc" "my_vpc_us_east_2" {
  provider = aws.us-east-2
  cidr_block = "10.1.0.0/16"
  tags = {
    "Name" = "myvpc-us-east-2"
  }
}

/*
Additional Note: 
provider = <PROVIDER NAME>.<ALIAS>  # This is a Meta-Argument from Resources Section nothing but a Special Argument
*/