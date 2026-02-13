provider "aws" {
  region = "us-east-1"
}


resource "aws_security_group" "strapi_sg" {
  name = "strapi-sg-faiz"

  ingress {
    from_port   = 1337
    to_port     = 1337
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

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
}

resource "aws_instance" "strapi_server" {
  ami           = "ami-0c1fe732b5494dc14"
  instance_type = "t2.micro"
  key_name      = "faiz"

  iam_instance_profile = "ec2-ecr-role"

  vpc_security_group_ids = [aws_security_group.strapi_sg.id]

  user_data = <<-EOF
              #!/bin/bash
              yum update -y
              amazon-linux-extras install docker -y
              service docker start
              usermod -a -G docker ec2-user

              docker pull 811738710312.dkr.ecr.ap-south-1.amazonaws.com/strapi-app:latest

              docker run -d -p 1337:1337 --name strapi \
              811738710312.dkr.ecr.ap-south-1.amazonaws.com/strapi-app:latest
              EOF

  tags = {
    Name = "Strapi-Terraform-Server"
  }
}

output "public_ip" {
  value = aws_instance.strapi_server.public_ip
}
