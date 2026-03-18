resource "aws_security_group" "example_sg" {
  name        = "web-server-sg"
  description = "Allow web and SSH traffic"
  vpc_id      = aws_vpc.vpc1.id  

  ingress {
    description = "SSH from your IP only"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["199.33.91.44/32"]  # 🔐 safer than 0.0.0.0/0
  }

  ingress {
    description = "HTTP from anywhere"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
ingress {
    description = "HTTP from anywhere"
    from_port   = 8080
    to_port     = 8080
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
  tags = {
    Name = "web-server-security-group"
  }
  depends_on = [ aws_vpc.vpc1 ]
}