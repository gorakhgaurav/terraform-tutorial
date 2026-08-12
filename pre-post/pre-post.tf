terraform {
    required_providers {
        aws = {
            source  = "hashicorp/aws"
            version = "~> 4.0"
        }
    }
}

variable "instance" {
    default = "m5.large"

}

data "aws_ec2_instance_type" "example"{
    instance_type = var.instance
}

resource "aws_instance" "instance" {
    instance_type = var.instance
    ami = "ami-02b64aa047cb5edf5"

    lifecycle {
      
      precondition {
        condition = data.aws_ec2_instance_type.example.free_tier_eligible
        error_message = "Only launch Ec2 free tier instance"
      }

      postcondition {
        condition = self.private_ip
        error_message = "Launch with Private Ip"
      }
    }
}