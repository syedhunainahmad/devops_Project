// Example root that wires module placeholders together for AWS
// This file is an example and uses local modules in this repo. It is meant for students to copy and adapt.

module "vpc" {
  source     = "../modules/aws_vpc"
  cidr_block = "10.0.0.0/16"
}

module "eks" {
  source       = "../modules/aws_eks"
  cluster_name = "devops-eks-example"
  vpc_id       = module.vpc.vpc_id
  subnet_ids   = module.vpc.public_subnet_ids
}

output "vpc_id" {
  value = module.vpc.vpc_id
}

output "eks_name" {
  value = module.eks.cluster_name
}
