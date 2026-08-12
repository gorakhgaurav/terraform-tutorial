data "aws_ami" "example" {
    most_recent = true
    owners = ["amazon"]

    filter {
        name = "virtualization type"
        values = ["hvm"]
    }
}