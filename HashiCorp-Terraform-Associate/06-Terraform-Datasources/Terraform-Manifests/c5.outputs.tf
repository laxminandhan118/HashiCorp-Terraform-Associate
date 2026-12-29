output "ec2_instance_public_ip" {
  description = "Public IP address of the EC2 instance"
  value       = aws_instance.my_ec2_instance.public_ip
}

output "ec2_instance_private_ip" {
  description = "Private IP address of the EC2 instance"
  value       = aws_instance.my_ec2_instance.private_ip
}

output "ec2_instance_id" {
  description = "ID of the EC2 instance"
  value       = aws_instance.my_ec2_instance.id
}

output "ec2_security_group_ids" {
  description = "Security Group IDs associated with the EC2 instance"
  value       = aws_instance.my_ec2_instance.vpc_security_group_ids
}

output "ec2_public_dns" {
  description = "Public DNS of the EC2 instance"
  value       = "http://${aws_instance.my_ec2_instance.public_dns}"
  sensitive   = true
}