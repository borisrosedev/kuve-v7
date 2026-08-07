locals {
  instance_prefix = "${var.author}-${var.context}"
}


resource "aws_key_pair" "instance_keypair" {
  key_name   = "${local.instance_prefix}-key"
  public_key = var.instance_public_key
}

resource "aws_instance" "brose_webserver" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  subnet_id              = var.subnet_id
  key_name               = aws_key_pair.instance_keypair.key_name
  vpc_security_group_ids = var.instance_security_group_ids

  tags = {
    Name = "web-server"
  }
}
