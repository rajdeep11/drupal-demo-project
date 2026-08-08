variable "name_prefix" {
  description = "Prefix used to name the security group (e.g. drupal-demo-dev)"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID where the security group will be created"
  type        = string
}

variable "ssh_allowed_cidr" {
  description = "CIDR block allowed to SSH into the instance (your IP, not 0.0.0.0/0)"
  type        = string
}