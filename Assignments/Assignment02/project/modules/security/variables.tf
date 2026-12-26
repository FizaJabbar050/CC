variable "vpc_id" {
  description = "VPC ID for the security groups"
  type        = string
}

variable "env_prefix" {
  description = "Resource naming prefix"
  type        = string
}

variable "my_ip" {
  description = "Ubuntu Server public IPv4 address with /32"
  type        = string
}
