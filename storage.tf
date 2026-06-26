# Core Storage Bucket Configuration

resource "google_storage_bucket" "core_bucket" {
  project                     = var.project_id
  name                        = var.gcs_bucket_name
  location                    = var.region
  force_destroy               = false
  uniform_bucket_level_access = true

  versioning {
    enabled = true
  }

  depends_on = [google_project_service.core_apis]

  lifecycle {
    prevent_destroy = true
  }
}
