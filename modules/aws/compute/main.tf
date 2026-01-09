resource "aws_security_group" "this" {
  name   = "${var.name}-sg"
  vpc_id = data.aws_subnet.selected_vpc.id

  ingress {
    from_port = 22
    to_port   = 22
    protocol  = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  ingress {
    from_port = 80
    to_port   = 80
    protocol  = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  ingress {
    from_port = 443
    to_port   = 443
    protocol  = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port = 0
    to_port   = 0
    protocol  = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_instance" "this" {
  count = var.count
  ami           = var.ami
  instance_type = var.instance_type
  subnet_id     = var.subnet_id
  vpc_security_group_ids = [aws_security_group.this.id]
  associate_public_ip_address = false
  key_name = var.key_name != "" ? var.key_name : null
  tags = merge(var.tags, { Name = "${var.name}-${count.index}" })

  provisioner "remote-exec" {
    when = "create"
    inline = [
      "sudo apt-get update -y",
      "sudo apt-get install -y docker.io",
      "sudo systemctl enable --now docker",
      "sudo docker run -d -p 443:443 --name nginx_app nginx_app:latest"
    ]
  }
}

data "aws_subnet" "selected_vpc" {
  id = var.subnet_id
}
