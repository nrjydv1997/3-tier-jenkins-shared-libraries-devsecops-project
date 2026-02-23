#------security group for jenkins server--------

resource "aws_security_group" "jenkins_worker_sg" {
  name = "jenkins_worker_sg"
  description = "Allow SSH and HTTP access"

  tags = {
    "Name" = "spot_sg"
  }

  ingress {
    from_port = 22
    to_port = 22
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port = 8080
    to_port = 8080
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port = 9000
    to_port = 9000
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port = 80
    to_port = 80
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

data "aws_ami" "ubuntu" {
    most_recent = true
    owners = ["099720109477"]

    filter {
      name = "name"
      values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
    }

    filter {
      name = "virtualization-type"
      values = ["hvm"]
    }
}

resource "aws_instance" "jenkins_server" {
  ami = data.aws_ami.ubuntu.id
  instance_type = "c7i-flex.large"
  vpc_security_group_ids = [aws_security_group.jenkins_worker_sg.id]
  key_name = "Devops-Key"
  user_data = file("script.sh")

  tags = {
    Name = "jenkins_server"
  }

  root_block_device {
    volume_size = 25
    volume_type = "gp3"
  }
}