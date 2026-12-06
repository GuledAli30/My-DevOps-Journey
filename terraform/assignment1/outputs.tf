output "instance_id" {
  description = "ID of the WordPress EC2 instance"
  value       = aws_instance.wordpress.id
}

output "public_ip" {
  description = "Public IP of the WordPress server"
  value       = aws_instance.wordpress.public_ip
}

output "public_dns" {
  description = "Public DNS name of the WordPress server"
  value       = aws_instance.wordpress.public_dns
}

output "wordpress_url" {
  description = "Open this in your browser to finish the WordPress setup"
  value       = "http://${aws_instance.wordpress.public_ip}"
}

output "vpc_id" {
  description = "ID of the VPC Terraform created"
  value       = aws_vpc.main.id
}

output "security_group_id" {
  description = "ID of the WordPress security group"
  value       = aws_security_group.wordpress_sg.id
}

