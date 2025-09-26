provider "aws" {
  region = "us-east-1"
}

# Get an existing EC2 instance by tag
data "aws_instance" "example" {
  filter {
    name   = "tag:owner"
    values = ["Madhav"]
  }
}

# Output instance ID
output "instance_id" {
  value = data.aws_instance.example.id
}

output "private_ip" {
  value = data.aws_instance.example.private_ip
}

# Fetch volume(s) attached to the instance
data "aws_ebs_volume" "attached" {
  filter {
    name   = "attachment.instance-id"
    values = [data.aws_instance.example.id]
  }
}

# Output volume ID
output "volume_id" {
  value = data.aws_ebs_volume.attached.id
}




#output "public_ip" {
#  value = data.aws_instance.example.public_ip
#}

#output "subnet_id" {
#  value = data.aws_instance.example.subnet_id
#}

#output "vpc_id" {
#  value = data.aws_instance.example.vpc_id
#}

#output "security_group_ids" {
#  value = data.aws_instance.example.security_groups[*].id
#}