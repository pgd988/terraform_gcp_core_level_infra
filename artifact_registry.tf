# Core Container & Artifact Registry

resource "google_artifact_registry_repository" "core_repo" {
  project       = var.project_id
  location      = var.region
  repository_id = var.artifact_registry_repo_id
  description   = "Core level container artifact repository"
  format        = "DOCKER"

  cleanup_policy_dry_run = false

  depends_on = [google_project_service.core_apis]

  lifecycle {
    prevent_destroy = true
  }
}
