
variable "gcp-project" {
  description = "GCP project"
  default     = ""imat-td-2026-202307631
}

variable "gcp-network" {
  description = "GCP network"
  default     = "default"
}

variable "gcp-region" {
  description = "GCP region"
  type        = string
  default     = "europe-west4"
}
variable "gcp-zone" {
  description = "GCP zone"
  type        = string
  default     = "europe-west4-a"
}
variable "gcp-cluster-name" {
  description = "Cluster name"
  type        = string
  default     = "repaso-final-cluster"
}

variable "gcp-node-count" {
  description = "K8s Worker nodes"
  type        = number
  default     = 2
}
variable "gcp-node-size" {
  description = "K8s Worker nodes"
  type        = string
  default     = "e2-small"
}
