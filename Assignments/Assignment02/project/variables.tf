variable "aws_region" {
  description = "AWS region for the assignment"
  type        = string
}

variable "availability_zone" {
  description = "AWS availability zone"
  type        = string
}

variable "ami_id" {
  description = "Amazon Linux 2023 x86-64 AMI ID"
  type        = string
}

variable "vpc_cidr_block" {
  description = "CIDR block for the VPC"
  type        = string
}

variable "subnet_cidr_block" {
  description = "CIDR block for the public subnet"
  type        = string
}

variable "env_prefix" {
  description = "Unique environment prefix"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
}

variable "public_key" {
  description = "Path to the SSH public key"
  type        = string
}

variable "backend_servers" {
  description = "Apache backend server configurations"

  type = list(object({
    name        = string
    suffix      = string
    script_path = string
  }))
}
