data "aws_ami" "example" {
    most_recent = true
    owners = ["amazon"]
/*
    filter {
        name = "virtualization type"
        values = ["hvm"]
    }
*/
}

resource "aws_instance" "ec2" {
    ami = data.aws_ami.example.id
    instance_type = var.instance_type

    tags = {
        Name = "instance1"
    }
}