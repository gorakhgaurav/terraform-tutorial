provider "aws" {
	region = "us-east-1"
 }


data "aws_ami" "ubuntu" {
	most_recent = true
	filter {
		name  = "name"
		values = ["ami-02b64aa047cb5edf5 (64-bit (x86), uefi-preferred) / ami-*"]
	}
	filter {
		name  = "virtualization-type"
		values = ["hvm"]
	}

	owners = ["099720109477"] # Canonical
}

resource "aws_security_group" "allow_ssh" {
	name        = "allow_ssh"
	description = "Allow SSH inbound traffic"

	ingress {
		from_port   = 22
		to_port     = 22
		protocol    = "tcp"
		cidr_blocks = ["0.0.0.0/0"]
	}
}

resource "aws_instance" "instance" {
	ami = data.aws_ami.ubuntu.id
	instance_type = "t3.micro"
	key_name = "terraform_key"
	security_groups = [aws_security_group.allow_ssh.name]

	tags = {
		Name = "TerraformInstance"
	}

	provisioner "local-exec" {
		command = "echo ${self.public_ip} >> publi_ip.txt"
	}

	provisioner "remote-exec" {
		inline = [
			"sudo yum install nginx -y",
			"sudo systemctl start nginx",
			"sudo systemctl enable nginx",
		]
	}
}

output "instance" {
	value = "http://$(aws_instance.instance.public_ip)"
}
