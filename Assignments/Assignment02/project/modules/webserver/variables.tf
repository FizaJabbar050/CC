
variable "env_prefix" {
  description = "Prefix used to identify assignment resources"
  type        = string
}

variable "instance_name" {
  description = "Name of the EC2 instance, such as nginx, web-1, web-2, or web-3"
  type        = string
}

variable "instance_type" {
  description = "AWS EC2 instance type"
  type        = string
}

variable "ami_id" {
  description = "Amazon Machine Image ID used to launch the EC2 instance"
  type        = string
}

variable "availability_zone" {
  description = "AWS availability zone where the EC2 instance will run"
  type        = string
}

variable "subnet_id" {
  description = "ID of the subnet in which the EC2 instance will be launched"
  type        = string
}

variable "security_group_id" {
  description = "ID of the security group attached to the EC2 instance"
  type        = string
}

variable "public_key" {
  description = "Path to the SSH public key file on the Terraform machine"
  type        = string
}

variable "script_path" {
  description = "Path to the user data setup script relative to the project root"
  type        = string
}

variable "instance_suffix" {
  description = "Unique suffix used to create a separate AWS key pair for each instance"
  type        = string
}

variable "common_tags" {
  description = "Common tags applied to the AWS resources"
  type        = map(string)
  default     = {}
}


