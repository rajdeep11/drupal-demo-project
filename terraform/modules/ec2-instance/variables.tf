variable "ami_id" {
  description = "AMI ID for the EC2 instance (Ubuntu 22.04, region-specific)"
  type        = string
}

variable "instance_name" {
  description = "Name tag for the EC2 instance"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type (use t3.micro for free tier)"
  type        = string
  default     = "t3.micro"
}

variable "security_group_id" {
  description = "Security group ID to attach to the instance"
  type        = string
}

variable "key_name" {
  description = "Name of the AWS key pair to use for SSH access"
  type        = string
}

variable "root_volume_size" {
  description = "Root EBS volume size in GB (free tier covers up to 30GB)"
  type        = number
  default     = 20
}