# --- Where this project deploys -------------------------------------------

variable "aws_region" {
  type = string
}

# --- Naming and tagging -----------------------------------------------------

# Prefixes every resource name and tag (e.g. "java-maven-platform")
variable "env_prefix" {
  type = string
}

# Environment label used in tags, e.g. "dev", "staging", "prod"
variable "environment" {
  type = string
}

# --- Networking --------------------------------------------------------------

# IP range for the Jenkins VPC, e.g. "10.10.0.0/16"
variable "vpc_cidr_block" {
  type = string
}

# IP range for the single public subnet inside that VPC
variable "subnet_cidr" {
  type = string
}

# AWS availability zone the subnet is created in, e.g. "eu-central-1a"
variable "availability_zone" {
  type = string
}

# Your public IP in CIDR form — the only address the security group allows over SSH
variable "admin_ip_cidr" {
  description = "Administrator public IP in CIDR notation"
  type        = string
}

# --- Compute -------------------------------------------------------------

# EC2 instance size for the Jenkins server, e.g. "t3.small"
variable "instance_type" {
  type = string
}

# Name of the EC2 key pair created in Phase 2 — must match exactly
variable "key_pair_name" {
  description = "Existing AWS EC2 key-pair name"
  type        = string
}