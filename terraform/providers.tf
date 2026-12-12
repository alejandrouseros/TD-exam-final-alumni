terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "6.5.0"
    }
  }
}

provider "google" {
  credentials = file("/home/aleuseros/gcp-sa-imat-td-2026-202307631.json")

  project = var.gcp-project
  region  = var.gcp-region
  zone    = var.gcp-zone
}
