AWS VPC module

This is a minimal skeleton for an AWS VPC Terraform module. It is intentionally small and meant as a starting point for the course project. Do not run it without proper AWS credentials and a remote backend.

Usage (example in root terraform aws folder):

module "vpc" {
  source = "./modules/aws_vpc"
  cidr_block = "10.0.0.0/16"
}
