provider "aws" {
  region = "us-east-1"
}

# Fetch EC2 instance by tag
data "aws_instance" "example" {
  filter {
    name   = "tag:owner"
    values = ["Madhav"]
  }

}

output "instance_id" {
  value = data.aws_instance.example.id
}

output "instance_name" {
  value = data.aws_instance.example.tags["Name"]
}

data "aws_ebs_volume" "attached_volumes" {
  for_each = toset(data.aws_instance.example.ebs_block_device[*].volume_id)

}


output "volume_ids" {
  value = [for v in data.aws_ebs_volume.attached_volumes : v.id ] 
  sensitive   = false
}

output "volume_sizes" {
  value = [for v in data.aws_ebs_volume.attached_volumes : v.size]
  sensitive   = false
}

output "volume_types" {
  value = [for v in data.aws_ebs_volume.attached_volumes : v.type]
  sensitive   = false
}

output "volume_azs" {
  value = [for v in data.aws_ebs_volume.attached_volumes : v.availability_zone]
  sensitive   = false
}