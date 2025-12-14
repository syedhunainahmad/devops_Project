resource "google_container_cluster" "gke" {
  name     = var.cluster_name
  location = var.location
  remove_default_node_pool = true
  initial_node_count = 1
}

output "cluster_name" {
  value = google_container_cluster.gke.name
}
