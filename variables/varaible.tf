provider "aws" {
    region = "us-east-1"
}

resource "aws_security_group" "allow_tls" {
    name = "terraform-firewall"
    description = "Managed by Terraform"
}

resource "aws_vpc_security_group_ingress_rule" "app_port" {
    security_group_id = aws_security_group.allow_tls.id
    cidr_ipv4         =  var.vpn_ip
    from_port         = 443
    to_port           = 443
    ip_protocol       = "tcp"
}