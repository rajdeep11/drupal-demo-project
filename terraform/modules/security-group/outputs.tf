output "security_group_id" {
  description = "ID of the created security group, used by the ec2-instance module"
  value       = aws_security_group.this.id
}