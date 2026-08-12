provider "aws" {
    region = "us-east-1"
}

resource "aws_instance" "myec2" {
    ami = "ami-013acec81a2c8ff79"
    instance_type = "t3.micro"
    tags = {
        Name = "MyEC2Instance"
    }
    lifecycle {
        prevent_destroy = false
    }
}

output "instance_id" {
    value = aws_instance.myec2.id
}