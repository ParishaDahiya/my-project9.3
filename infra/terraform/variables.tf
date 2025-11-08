variable "aws_region" { default = "us-east-1" }
variable "vpc_cidr" { default = "10.0.0.0/16" }
variable "public_subnet_cidrs" { type = list(string), default = ["10.0.1.0/24", "10.0.2.0/24"] }
variable "instance_type" { default = "t3.micro" }
variable "key_name" { description = "SSH key pair name (optional)" }
variable "allowed_ssh_cidr" { default = "0.0.0.0/0" } # restrict in prod
variable "owner_tag" { default = "my-team" }
variable "frontend_image" { default = "ghcr.io/ORG/frontend:latest" }
variable "backend_image" { default = "ghcr.io/ORG/backend:latest" }
