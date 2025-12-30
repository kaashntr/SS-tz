resource "aws_vpc" "my-vpc" {
  cidr_block = var.vpc_cidr
}
resource "aws_subnet" "private-subnet" {
  vpc_id     = aws_vpc.my-vpc.id
  cidr_block = var.private_subnet_cidr
  availability_zone = "us-east-1b"
}
resource "aws_subnet" "public-subnet" {
  vpc_id     = aws_vpc.my-vpc.id
  cidr_block = var.public_subnet_cidr
  availability_zone = "us-east-1b"
}
resource "aws_internet_gateway" "public-gw" {
  vpc_id = aws_vpc.my-vpc.id
}
resource "aws_eip" "nat-gateway-eip" {
  domain = "vpc"
}
resource "aws_nat_gateway" "nat-gw" {
  allocation_id = aws_eip.nat-gateway-eip.id
  subnet_id     = aws_subnet.public-subnet.id
}
resource "aws_route_table" "public-route-table" {
  vpc_id = aws_vpc.my-vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.public-gw.id
  
  }
}
resource "aws_route_table" "nat-route-table" {
  vpc_id = aws_vpc.my-vpc.id

  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = aws_nat_gateway.nat-gw.id
  }
}
resource "aws_route_table_association" "public-subnet-association" {
  subnet_id      = aws_subnet.public-subnet.id
  route_table_id = aws_route_table.public-route-table.id
}
resource "aws_route_table_association" "nat-route-table-association" {
  subnet_id      = aws_subnet.private-subnet.id
  route_table_id = aws_route_table.nat-route-table.id
}