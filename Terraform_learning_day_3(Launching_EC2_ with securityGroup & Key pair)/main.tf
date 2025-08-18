provider "aws" {
  region = var.aws_region
}

data "aws_ami" "conical" {
  most_recent = true
  owners      = ["099720109477"]

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-focal-20.04-amd64-server-*"]
  }
}
resource "aws_instance" "my_instance_fm_terra" {
  ami                    = data.aws_ami.conical.id
  instance_type          = "t2.micro"
  key_name               = "logeshkey"
  vpc_security_group_ids = [aws_security_group.my_terra_secrity_grp.id]
  user_data              = <<-EOF
              #!/bin/bash
              apt-get update -y
              apt-get install -y nginx
              systemctl enable nginx
              systemctl start nginx
              echo "<h1>Hello from Terraform + Nginx</h1>" > /var/www/html/index.html
              EOF
    tags = {
      Name = "my_instance_fm_terra"
    }
}

resource "aws_security_group" "my_terra_secrity_grp" {
  name        = "my_terra_security_group"
  description = "Allow SSH and HTTP traffic"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]

  }

  ingress {
    from_port   = 80
    to_port     = 80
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

