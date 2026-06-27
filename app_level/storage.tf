# Application GCS Buckets & Backup Schedules

resource "google_storage_bucket" "app_backup_bucket" {
  project                     = var.project_id
  name                        = "${var.project_id}-${var.app_name}-backups"
  location                    = var.region
  force_destroy               = false
  uniform_bucket_level_access = true

  versioning {
    enabled = true
  }

  # Automated backup schedule cleanup rule: retain backups for 30 days
  lifecycle_rule {
    condition {
      age = 30
    }
    action {
      type = "Delete"
    }
  }

  lifecycle {
    prevent_destroy = true
  }
}

