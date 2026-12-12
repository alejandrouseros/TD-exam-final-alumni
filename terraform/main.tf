resource "google_container_cluster" "primary" {
  name     = var.gpc-cluster-name
  location = var.gpc-zone

  remove_default_node_pool = true
  initial_node_count       = 1
  deletion_protection = false

  network    = var.gpc-network
  subnetwork = "default"
}

resource "google_container_node_pool" "primary_nodes" {
  name       = "${var.gcp-cluster-name}-node-pool"
  cluster    = google_container_cluster.primary.name
  location   = var.gpc-zone
  node_count = var.gpc-node-count

  node_config {
    machine_type = var.gpc-node-size
    disk_size_gb = "20"
    oauth_scopes = [
      "https://www.googleapis.com/auth/cloud-platform",
    ]
  }
}



