# Cloud Computing Assignment 02

## Project Title
Deploy a Multi-Tier Web Stack with Terraform and Nginx

## Overview
This project deploys a multi-tier web architecture on AWS using Terraform.

Nginx acts as the frontend reverse proxy and load balancer, while three Apache backend servers handle application requests.

## Technologies
- AWS EC2
- AWS VPC
- Terraform
- Nginx
- Apache
- Bash
- SSL/TLS

## Infrastructure
- One VPC and public subnet
- One Nginx frontend server
- Three Apache backend servers
- AWS security groups
- HTTPS configuration
- Reverse proxy and load balancing
- Proxy caching
- Custom error pages
- Request rate limiting
- Backend health monitoring

## Project Structure
- `main.tf` – Main infrastructure configuration
- `variables.tf` – Input variables
- `locals.tf` – Local values
- `outputs.tf` – Terraform outputs
- `modules/networking/` – Networking resources
- `modules/security/` – Security groups
- `modules/webserver/` – EC2 instances
- `scripts/` – Apache, Nginx, and health-check scripts
- `terraform.tfvars.example` – Example configuration

## Deployment

```bash
terraform init
terraform fmt -recursive
terraform validate
terraform plan
terraform apply
