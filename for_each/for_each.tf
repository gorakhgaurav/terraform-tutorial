provider "aws" {
    region = "us-east-1"
}

variable "username" {
    description = "List of user in SI product"
    type = set(string)
    default = ["user1", "user2", "user3", "user4", "user5"]
}

resource "aws_iam_user" "user" {
    for_each = var.username
    name = each.value
}

output "user" {
    # when using for_each the resource is a map; use values() to get a list
    value = values(aws_iam_user.user)[*].name
}