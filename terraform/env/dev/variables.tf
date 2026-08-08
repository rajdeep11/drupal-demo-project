variable "region" {
  description = "AWS region"
  type        = string
  default     = "ap-south-1"
}

variable "environment_tag" {
  description = "Environment label used for tagging"
  type        = string
  default     = "development"
}

variable "project_name" {
  description = "Project name prefix"
  type        = string
  default     = "drupal-demo-project"
}

variable "availability_zones" {
  description = "Availability zones to use"
  type        = list(string)
  default     = ["ap-south-1a", "ap-south-1b", "ap-south-1c"]
}

variable "ami_id" {
  description = "AMI for optional EC2 instance"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "key_name" {
  description = "EC2 key pair name"
  type        = string
}

variable "default_tags" {
  description = "Default tags applied to resources"
  type        = map(string)
  default     = {}
}

variable "vpc_id" {
  description = "VPC ID where resources will be created (use your account's default VPC)"
  type        = string
}
