provider "aws" {
  region = "us-east-1"
}

resource "aws_instance" "three" {
  ami           = "ami-02dfbd4ff395f2a1b"
  instance_type = "t2.micro"

  user_data = <<-EOF
              #!/bin/bash
              yum update -y
              yum install nginx -y
              systemctl start nginx
              systemctl enable nginx
              EOF

  tags = {
    Name = "nginx-server"
  }
}
