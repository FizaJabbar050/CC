output "vpc_id" {
  description = "ID of the assignment VPC"
  value       = aws_vpc.myapp_vpc.id
}

output "subnet_id" {
  description = "ID of the public subnet"
  value       = module.networking.subnet_id
}

output "internet_gateway_id" {
  description = "ID of the internet gateway"
  value       = module.networking.igw_id
}

output "nginx_instance_id" {
  description = "ID of the Nginx proxy instance"
  value       = module.nginx_server.instance_id
}

output "nginx_public_ip" {
  description = "Public IP address of the Nginx proxy"
  value       = module.nginx_server.public_ip
}

output "nginx_private_ip" {
  description = "Private IP address of the Nginx proxy"
  value       = module.nginx_server.private_ip
}

output "backend_servers_info" {
  description = "Information about all Apache backend servers"

  value = {
    for name, server in module.backend_servers : name => {
      instance_id = server.instance_id
      public_ip   = server.public_ip
      private_ip  = server.private_ip
    }
  }
}

output "configuration_guide" {
  description = "Basic assignment deployment information"

  value = {
    region            = var.aws_region
    availability_zone = var.availability_zone
    environment       = var.env_prefix
    proxy             = "Nginx"
    primary_servers   = ["web-1", "web-2"]
    backup_server     = "web-3"
  }
}
