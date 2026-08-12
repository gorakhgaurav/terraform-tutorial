provider "aws" {
  region = "us-west-2"
}

variable "region" {
  description = "The AWS region to deploy resources in"
  type        = string
  default     = "us-west-2"
}

variable "instance_type" {
  description = "Type of instance to launch"
  type = map
  default     = {
    "us-west-2" = "t2.micro"
    "us-east-1" = "t2.small"
    "ap-southeast-1" = "t2.medium"
  }
}

variable "ami" {
    description = "The AMI ID to use for the instance"
    type = list
    default = ["ami-0c55b159cbfafe1f0", "ami-0d5d9d301c853a04a", "ami-0e472ba40eb589f49"]
 }

 variable "tags" {
    description = "Tags to apply to the instance"
    type = list(map(string))
    default = [
        {
            Name = "MyInstance"
            Environment = "Development"
        },
        {
            Name = "MyInstance2"
            Environment = "Production"
            Owner = "Jane Smith"
        },
        {
            Name = "MyInstance3"
            Environment = "Production"
            Owner = "John Corner"
        }
    ]
 }
 

 resource "aws_instance" "example" {
    ami = element(var.ami, count.index)
    instance_type = lookup(var.instance_type, var.region)
    count = length(var.ami)

    tags = {
        Name = lookup(var.tags[count.index], "Name", "DefaultName")
        CreatedBy = lookup(var.tags[count.index], "Owner", "Unknown")
    }
 }