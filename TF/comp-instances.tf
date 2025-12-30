resource "aws_key_pair" "web-key" {
  key_name   = "web-key"
  public_key = file("~/.ssh/my-aws-web-key.pub") 
}

resource "aws_instance" "web" {
  ami           = "ami-0c7217cdde317cfec" 
  instance_type = "t3.micro"            
  subnet_id                   = aws_subnet.public-subnet.id
  vpc_security_group_ids      = [aws_security_group.public-sg.id]
  availability_zone = "us-east-1b"
  associate_public_ip_address = true      
  key_name = aws_key_pair.web-key.key_name
}
resource "aws_instance" "db" {
  ami           = "ami-0c7217cdde317cfec" 
  instance_type = "t3.micro"            
  availability_zone = "us-east-1b"
  subnet_id                   = aws_subnet.private-subnet.id
  vpc_security_group_ids      = [aws_security_group.private-sg.id]  
  key_name = aws_key_pair.web-key.key_name
}
