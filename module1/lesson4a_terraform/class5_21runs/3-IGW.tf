resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.run20.id

  tags = {
    Name    = "run20_IG"
    Service = "application1"
    Owner   = "Luke"
    Planet  = "Musafar"
  }
}