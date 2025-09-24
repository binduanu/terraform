resource "aws_instance" "provisioner" {
  ami = "ami-0b4f379183e5706b9"
  instance_type = "t2.micro"

  provisioner "local-exec" {
    command = "echo ${self.private_ip} > inventory"
  }
}

resource "aws_instance" "remote" {
  ami = "ami-0b4f379183e5706b9"
  instance_type = "t2.micro"
  security_groups = ["sg-013f71b1b5041f2e7"]
  subnet_id = "subnet-09863c54177764565" # I have to change this subnet_id

  connection {
    type     = "ssh"
    user     = "centos"
    password = "DevOps321"
    host     = self.public_ip
  }

  provisioner "remote-exec" {
    inline = [
      "sudo yum install nginx -y",
      "sudo systemctl start nginx"
    ]
  }
}