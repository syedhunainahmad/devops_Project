# -----------------------------------------------------------------------------
# GCP PROVIDER
# -----------------------------------------------------------------------------
terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 5.0"
    }
    # We will need the kubernetes provider later to deploy applications.
    kubernetes = {
      source = "hashicorp/kubernetes"
      version = "~> 2.20"
    }
  }
}

# The provider automatically uses the GOOGLE_APPLICATION_CREDENTIALS environment variable
provider "google" {
  project = "iris-project-001" # Your project ID
  region  = "us-central1"
  zone    = "us-central1-c" # Zonal cluster for free tier
}

# -----------------------------------------------------------------------------
# 1. NETWORKING (VPC, Subnet)
# -----------------------------------------------------------------------------

# VPC Network
resource "google_compute_network" "vpc_network" {
  name                    = "vpc-devops-proj"
  auto_create_subnetworks = false # Custom VPC for better control
}

# Subnet for GKE Nodes
resource "google_compute_subnetwork" "gke_subnet" {
  name          = "subnet-gke"
  ip_cidr_range = "10.10.0.0/20"
  region        = "us-central1"
  network       = google_compute_network.vpc_network.id

  # Secondary ranges for Pods and Services (VPC-Native GKE)
  secondary_ip_range {
    range_name    = "gke-pods"
    ip_cidr_range = "10.20.0.0/16"
  }
  secondary_ip_range {
    range_name    = "gke-services"
    ip_cidr_range = "10.30.0.0/16"
  }
}

# -----------------------------------------------------------------------------
# 2. GKE CLUSTER
# -----------------------------------------------------------------------------

resource "google_container_cluster" "gke_cluster" {
  name     = "gke-devops-proj"
  location = "us-central1-c" # Zone must match subnet/node-pool location
  
  # Configuration for VPC-native cluster
  ip_allocation_policy {
    cluster_secondary_range_name = google_compute_subnetwork.gke_subnet.secondary_ip_range[0].range_name
    services_secondary_range_name = google_compute_subnetwork.gke_subnet.secondary_ip_range[1].range_name
  }

  network    = google_compute_network.vpc_network.name
  subnetwork = google_compute_subnetwork.gke_subnet.name
  
  # Remove the default node pool to manage it separately (Recommended)
  remove_default_node_pool = true
  initial_node_count       = 1 
  
  # Need to enable required APIs (done in previous step, but good to ensure)
  depends_on = [
    google_compute_subnetwork.gke_subnet
  ]
}

# Separately Managed Node Pool (1 node for free tier testing)
resource "google_container_node_pool" "primary_nodes" {
  name       = "primary-pool"
  location   = "us-central1-c"
  cluster    = google_container_cluster.gke_cluster.name
  node_count = 1 # Keep at 1 for cost efficiency

  node_config {
    machine_type = "e2-medium" # Suitable machine type
    
    # Must have necessary scopes for GKE to function (e.g., pulling images, logging)
    oauth_scopes = [
      "https://www.googleapis.com/auth/cloud-platform",
    ]
  }
}
