variable "vpc_id" {
  description = "ID of the root VPC"
  type        = string
}

variable "default_route_table_id" {
  description = "Main route table ID of the VPC"
  type        = string
}

variable "subnet_cidr_block" {
  description = "Public subnet CIDR"
  type        = string
}

variable "availability_zone" {
  description = "Availability zone"
  type        = string
}

variable "env_prefix" {
  description = "Resource naming prefix"
  type        = string
}

variable "common_tags" {
  description = "Common resource tags"
  type        = map(string)
}
