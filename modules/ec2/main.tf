resource "aws_instance" "ec2" {
  ami                    = var.ami
  instance_type          = var.instance_type
  subnet_id              = var.subnet_id
  vpc_security_group_ids = [var.security_group]
  key_name               = var.key_name

  provisioner "file" {
    source      = "${path.root}/scripts/install_nginx.sh"
    destination = "/home/ubuntu/install_nginx.sh"
  }

  provisioner "remote-exec" {
    inline = [
      "chmod +x install_nginx.sh",
      "./install_nginx.sh"
    ]
  }

  connection {
    type        = "ssh"
    user        = "ubuntu"
    private_key = file("/home/ubuntu/my-key.pem")
    host        = self.public_ip
  }

  tags = {
    Name = "Terraform-EC2"
  }
}
