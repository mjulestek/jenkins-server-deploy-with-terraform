# Pin the Terraform CLI and AWS provider versions so `terraform init`
# always resolves the same behavior, on any machine.
terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

# Every resource below is created in the region set in terraform.tfvars.
provider "aws" {
  region = var.aws_region
}