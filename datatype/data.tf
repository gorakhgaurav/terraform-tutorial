provider "aws" {
    region = "us-east-1"
}

output "variable_value" {
    value = var.my-app
}  