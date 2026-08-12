provider "aws" {
    region = "us-east-1"
}

variable "username" {
    description = "List of user in SI product"
    type = map(object({
        Name  = string
        Age   = number
        Email = string
    }))
    default = {
        "user1" = {
            Name  = "user1"
            Age   = 25
            Email = "gaurav.dubey@gmail.com"
        },
        "user2" = {
            Name  = "user2"
            Age   = 30
            Email = "user2@example.com"
        },
        "user3" = {
            Name  = "user3"
            Age   = 35
            Email = "user3@example.com"
        }
    }
}

resource "aws_iam_user" "user" {
    for_each = var.username
    name = each.value.Name
}