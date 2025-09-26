provider "aws" {
  region = "us-east-1"
}

# Fetch EC2 instance by tag
data "aws_instance" "example" {
  filter {
    name   = "tag:Owner"
    values = ["Madhav"]
  }

  most_recent = true
}

output "instance_id" {
  value = data.aws_instance.example.id
}

output "instance_name" {
  value = data.aws_instance.example.tags["Name"]
}