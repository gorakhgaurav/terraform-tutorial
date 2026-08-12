provider "aws" {
  region = "us-east-1"
}

variable "sg_port" {
    type = list(number)
    default = [ 8100, 8200, 8300 ]
}
resource "aws_security_group" "example" {
    name = "example-sg"

    dynamic "ingress" {
        for_each = var.sg_port
        content {
            from_port = ingress.value
            to_port = ingress.value
            cidr_blocks = ["0.0.0.0/0"]
            protocol = "tcp"
        }
    }
}
