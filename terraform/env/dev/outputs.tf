output "ec2_public_ip" {
  description = "Public IP address of the Drupal EC2 instance"
  value       = module.ec2_instance.public_ip
}

output "ec2_instance_id" {
  description = "ID of the Drupal EC2 instance"
  value       = module.ec2_instance.instance_id
}