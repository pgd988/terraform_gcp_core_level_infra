# GSM Sharing Export Layer for Platform Level
# Stores platform infrastructure IDs in Google Secret Manager (GSM) secrets
# so downstream application layers (app_level) can consume them independently.

locals {
  platform_outputs = var.enable_gke ? {
    "platform-gke-cluster-name" = module.gke_cluster.name
    "platform-gke-endpoint"     = module.gke_cluster.endpoint
    "platform-gke-ca-cert"      = module.gke_cluster.cluster_ca_certificate
  } : {}
}

resource "google_secret_manager_secret" "platform_secrets" {
  for_each = local.platform_outputs

  project   = var.project_id
  secret_id = each.key

  replication {
    auto {}
  }

  lifecycle {
    prevent_destroy = true
  }
}

resource "google_secret_manager_secret_version" "platform_secret_versions" {
  for_each = local.platform_outputs

  secret      = google_secret_manager_secret.platform_secrets[each.key].id
  secret_data = each.value

  lifecycle {
    prevent_destroy = true
  }
}
