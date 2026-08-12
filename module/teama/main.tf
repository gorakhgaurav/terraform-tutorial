module "ec2" {
  source = "../ec2"
}

resource "null_resource" "write_ip" {
  provisioner "local-exec" {
    command = "echo ${module.ec2.instance_public_ip} > ip.txt"
  }

  triggers = {
    public_ip = module.ec2.instance_public_ip
  }
}