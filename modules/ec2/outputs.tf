output "key_name" {
  description = "the key pair name"
  value       = aws_key_pair.ec2_key_pair.id

}

output "instance_id" {
  description = "the ID of the to be created ec2 instance"
  value       = aws_instance.ec2_ubuntu_latest.id

}

output "availability_zone" {
  description = "the AZ of the to be created ec2 instance"
  value       = aws_instance.ec2_ubuntu_latest.availability_zone

}
