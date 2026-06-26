# GSM Sharing Export Layer
# Stores core infrastructure IDs in Google Secret Manager (GSM) secrets
# so downstream repositories can consume them independently of core HCL state.

locals {
  core_outputs = {
    "core-infra-vpc-id"               = google_compute_network.core_vpc.id
    "core-infra-vpc-name"             = google_compute_network.core_vpc.name
    "core-infra-public-subnet-id"     = google_compute_subnetwork.public_subnet.id
    "core-infra-private-subnet-id"    = google_compute_subnetwork.private_subnet.id
    "core-infra-gcs-bucket-name"      = google_storage_bucket.core_bucket.name
    "core-infra-artifact-registry-id" = google_artifact_registry_repository.core_repo.id
  }
}

resource "google_secret_manager_secret" "core_secrets" {
  for_each = local.core_outputs

  project   = var.project_id
  secret_id = each.key

  replication {
    auto {}
  }

  depends_on = [google_project_service.core_apis]

  lifecycle {
    prevent_destroy = true
  }
}

resource "google_secret_manager_secret_version" "core_secret_versions" {
  for_each = local.core_outputs

  secret      = google_secret_manager_secret.core_secrets[each.key].id
  secret_data = each.value

  lifecycle {
    prevent_destroy = true
  }
}
