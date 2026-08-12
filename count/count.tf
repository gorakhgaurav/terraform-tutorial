provider "aws" {
  region = "us-west-2"
}

variable "dev_user" {
    type = list
    default = ["user1", "user2", "user3"]
}

resource "aws_iam_user" "user" {
    count = 3
    name = var.dev_user[count.index]
}