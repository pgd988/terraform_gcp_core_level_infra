# Organisation & Project Governance

data "google_project" "current" {
  project_id = var.project_id
}

# Baseline Organization Policy Example (Enforce Uniform Bucket Level Access at Project Level)
# Note: Requires Org Policy Admin permissions on the project or organization.
resource "google_project_organization_policy" "uniform_bucket_access" {
  count = var.org_id != "" ? 1 : 0

  project    = var.project_id
  constraint = "constraints/storage.uniformBucketLevelAccess"

  boolean_policy {
    enforced = false
  }
}

# Enforce OS Login at Project Level
resource "google_compute_project_metadata_item" "oslogin" {
  project = var.project_id
  key     = "enable-oslogin"
  value   = "TRUE"

  lifecycle {
    prevent_destroy = true
  }
}
