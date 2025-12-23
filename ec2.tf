# -----------------------
# Security Group
# -----------------------
resource "aws_security_group" "ec2_sg" {
  name   = "ec2-sg"
  vpc_id = aws_vpc.main_vpc.id

  ingress {
    from_port   = 22
    to_port     = 22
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
    Name = "EC2-SG"
  }
}

# -----------------------
# Public EC2 Instances
# -----------------------
resource "aws_instance" "public_ec2_1" {
  ami                         = "ami-0a7cf821b91bcccbc"
  instance_type               = "t2.micro"
  subnet_id                   = aws_subnet.public_1a.id
  vpc_security_group_ids      = [aws_security_group.ec2_sg.id]
  associate_public_ip_address = true
  key_name                    = "your-key-name"

  tags = {
    Name = "Public-EC2-1"
  }
}

resource "aws_instance" "public_ec2_2" {
  ami                         = "ami-0a7cf821b91bcccbc"
  instance_type               = "t2.micro"
  subnet_id                   = aws_subnet.public_1b.id
  vpc_security_group_ids      = [aws_security_group.ec2_sg.id]
  associate_public_ip_address = true
  key_name                    = "your-key-name"

  tags = {
    Name = "Public-EC2-2"
  }
}

# -----------------------
# Private EC2 Instances
# -----------------------
resource "aws_instance" "private_ec2_1" {
  ami                    = "ami-0a7cf821b91bcccbc"
  instance_type          = "t2.micro"
  subnet_id              = aws_subnet.private_1a.id
  vpc_security_group_ids = [aws_security_group.ec2_sg.id]
  key_name               = "your-key-name"

  tags = {
    Name = "Private-EC2-1"
  }
}

resource "aws_instance" "private_ec2_2" {
  ami                    = "ami-0a7cf821b91bcccbc"
  instance_type          = "t2.micro"
  subnet_id              = aws_subnet.private_1b.id
  vpc_security_group_ids = [aws_security_group.ec2_sg.id]
  key_name               = "your-key-name"

  tags = {
    Name = "Private-EC2-2"
  }
}
