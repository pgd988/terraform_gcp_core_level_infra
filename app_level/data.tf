# GSM Infrastructure & Platform Data Consumption
# Reads foundational resource IDs published into Google Secret Manager by upstream layers.

provider "google" {
  project = var.project_id
  region  = var.region
  zone    = var.zone
}

# --- Core Layer Secrets ---

data "google_secret_manager_secret_version" "core_vpc_id" {
  project = var.project_id
  secret  = "core-infra-vpc-id"
}

data "google_secret_manager_secret_version" "core_vpc_name" {
  project = var.project_id
  secret  = "core-infra-vpc-name"
}

data "google_secret_manager_secret_version" "core_private_subnet_id" {
  project = var.project_id
  secret  = "core-infra-private-subnet-id"
}

# --- Platform Layer Secrets (GKE) ---

data "google_secret_manager_secret_version" "gke_cluster_name" {
  project = var.project_id
  secret  = "platform-gke-cluster-name"
}

locals {
  vpc_id            = data.google_secret_manager_secret_version.core_vpc_id.secret_data
  vpc_name          = data.google_secret_manager_secret_version.core_vpc_name.secret_data
  private_subnet_id = data.google_secret_manager_secret_version.core_private_subnet_id.secret_data
  gke_cluster_name  = data.google_secret_manager_secret_version.gke_cluster_name.secret_data
}
