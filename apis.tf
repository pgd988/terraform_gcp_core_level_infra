# Explicit GCP API Management
# Enables required APIs for core infrastructure services.

resource "google_project_service" "core_apis" {
  for_each = var.manage_apis ? toset(var.enabled_apis) : toset([])

  project            = var.project_id
  service            = each.key
  disable_on_destroy = false
}
