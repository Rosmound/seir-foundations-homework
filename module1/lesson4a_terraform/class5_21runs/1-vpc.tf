# this  makes  vpc.id which is aws_vpc.run--.id
resource "aws_vpc" "run20" {
  cidr_block = "10.214.0.0/16"

  tags = {
    Name    = "run20"
    Service = "application1"
    Owner   = "Chewbacca"
    Planet  = "Mustafar"
  }
}