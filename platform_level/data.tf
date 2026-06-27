# GSM Core Infrastructure Data Consumption
# Reads foundational resource IDs published into Google Secret Manager by the Core level repo.

data "google_secret_manager_secret_version" "core_vpc_id" {
  project = var.project_id
  secret  = "core-infra-vpc-id"
}

data "google_secret_manager_secret_version" "core_vpc_name" {
  project = var.project_id
  secret  = "core-infra-vpc-name"
}

data "google_secret_manager_secret_version" "core_public_subnet_id" {
  project = var.project_id
  secret  = "core-infra-public-subnet-id"
}

data "google_secret_manager_secret_version" "core_private_subnet_id" {
  project = var.project_id
  secret  = "core-infra-private-subnet-id"
}

locals {
  vpc_id            = data.google_secret_manager_secret_version.core_vpc_id.secret_data
  vpc_name          = data.google_secret_manager_secret_version.core_vpc_name.secret_data
  public_subnet_id  = data.google_secret_manager_secret_version.core_public_subnet_id.secret_data
  private_subnet_id = data.google_secret_manager_secret_version.core_private_subnet_id.secret_data
}
