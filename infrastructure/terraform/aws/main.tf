# -----------------------------------------------------------------------------
# AWS PROVIDER
# -----------------------------------------------------------------------------
provider "aws" {
  region = "ap-south-1"
}

# -----------------------------------------------------------------------------
# 1. NETWORKING (VPC, Subnets, Internet Gateway)
# -----------------------------------------------------------------------------

# VPC Definition
resource "aws_vpc" "main" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_hostnames = true
  tags = { 
    Name = "devops-vpc" 
  }
}

# Internet Gateway (Allows traffic in/out of the VPC)
resource "aws_internet_gateway" "gw" {
  vpc_id = aws_vpc.main.id
  tags = {
    Name = "devops-igw"
  }
}

# Route Table (Defines routes, including the route to the Internet Gateway)
resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.gw.id
  }

  tags = {
    Name = "Public-Route-Table"
  }
}

# 2. SUBNETS (EKS Requirement: At least two subnets in different Availability Zones)

# Subnet 1 (AZ a)
resource "aws_subnet" "public_1" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.0.1.0/24"
  availability_zone       = "ap-south-1a" # Change if your region doesn't support 'a'
  map_public_ip_on_launch = true

  tags = {
    Name                                       = "Public-Subnet-1"
    "kubernetes.io/cluster/devops-eks"         = "shared" # Tag required for EKS discovery
    "kubernetes.io/role/elb"                   = "1"      # Tag required for ALB/NLB
  }
}

# Subnet 2 (AZ b)
resource "aws_subnet" "public_2" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.0.2.0/24"
  availability_zone       = "ap-south-1b" # Change if your region doesn't support 'b'
  map_public_ip_on_launch = true

  tags = {
    Name                                       = "Public-Subnet-2"
    "kubernetes.io/cluster/devops-eks"         = "shared" # Tag required for EKS discovery
    "kubernetes.io/role/elb"                   = "1"      # Tag required for ALB/NLB
  }
}

# Attach Subnets to Route Table
resource "aws_route_table_association" "a_public" {
  subnet_id      = aws_subnet.public_1.id
  route_table_id = aws_route_table.public.id
}
resource "aws_route_table_association" "b_public" {
  subnet_id      = aws_subnet.public_2.id
  route_table_id = aws_route_table.public.id
}


# -----------------------------------------------------------------------------
# 3. EKS CLUSTER
# -----------------------------------------------------------------------------

resource "aws_eks_cluster" "eks_cluster" {
  name     = "devops-eks"
  version  = "1.29" # Recommended to specify a version
  
  # The fixed ARN from your successful CLI command
  role_arn = "arn:aws:iam::962800763252:role/EKS-Cluster-Role"
  
  # Pass the IDs of the newly created subnets to the EKS configuration
  vpc_config {
    subnet_ids = [
      aws_subnet.public_1.id, 
      aws_subnet.public_2.id
    ]
    # Required for private clusters; good practice to include
    endpoint_private_access = false
    endpoint_public_access  = true
  }
  
  tags = {
    Name = "devops-eks-control-plane"
  }
  
  # Ensure the cluster waits for the VPC to be available
  depends_on = [
    aws_route_table_association.a_public,
    aws_route_table_association.b_public
  ]
}