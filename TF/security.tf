resource "aws_security_group" "public-sg" {
  name        = "allow-ssh-for-web"
  description = "Security group to allow SSH access"
  vpc_id      = aws_vpc.my-vpc.id

  ingress {
    description      = "SSH from anywhere"
    from_port        = 22
    to_port          = 22
    protocol         = "tcp"
    cidr_blocks      = ["${var.ssh-allowed-ip}/32"]
  }
  ingress{
    description      = "Allow HTTP"
    from_port        = 0
    to_port          = 8080
    protocol         = "tcp"
    cidr_blocks      = ["0.0.0.0/0"]
  }
  egress {
    description      = "Allow all outbound traffic"
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
  }
}
resource "aws_security_group" "private-sg" {
  name        = "allow-ssh-for-db"
  description = "Security group to allow SSH access"
  vpc_id      = aws_vpc.my-vpc.id

  ingress {
    description      = "SSH from public subnet"
    from_port        = 22
    to_port          = 22
    protocol         = "tcp"
    cidr_blocks      = [aws_subnet.public-subnet.cidr_block]
  }
  ingress {
    description      = "Allow MySQL"
    from_port        = 0
    to_port          = 3306
    protocol         = "tcp"
    cidr_blocks      = [aws_subnet.public-subnet.cidr_block]
  }
  egress {
    description      = "Allow all outbound traffic"
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
  }
}
