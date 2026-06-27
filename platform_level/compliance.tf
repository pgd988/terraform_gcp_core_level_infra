module "soc2_compliance" {
  # Pinned to an official release tag (calver format: vYYYY.MM.DD-<short_sha>).
  # The project publishes an automated release tag for every commit to main.
  # To update: find the latest tag at https://github.com/GoogleCloudPlatform/gcp-hardening-toolkit/releases
  source = "github.com/GoogleCloudPlatform/gcp-hardening-toolkit//blueprints/gcp-compliance-soc2?ref=v2026.06.17-ab723cc"

  parent          = "projects/${var.project_id}"
  project_id      = var.project_id
  billing_project = var.project_id

  # Toggle all inner modules based on our variable, avoiding the module count error
  enable_soc2_org_policies                             = var.enable_soc2_compliance
  enable_sql_mysql_constraints                         = var.enable_soc2_compliance
  enable_sql_postgresql_constraints                    = var.enable_soc2_compliance
  enable_sql_sqlserver_constraints                     = var.enable_soc2_compliance
  enable_alloydb_constraints                           = var.enable_soc2_compliance
  enable_dns_constraint                                = var.enable_soc2_compliance
  enable_dns_policy_logging_constraint                 = var.enable_soc2_compliance
  enable_bq_dataset_cmek_constraint                    = var.enable_soc2_compliance
  enable_dataproc_cmek_constraint                      = var.enable_soc2_compliance
  enable_instance_no_default_sa_constraint             = var.enable_soc2_compliance
  enable_instance_no_default_sa_full_scopes_constraint = var.enable_soc2_compliance
  enable_instance_no_ip_forwarding_constraint          = var.enable_soc2_compliance
  enable_dnssec_no_rsasha1_constraint                  = var.enable_soc2_compliance
}

resource "google_kms_key_ring" "soc2_keyring" {
  count    = var.enable_soc2_compliance ? 1 : 0
  name     = "soc2-platform-keyring"
  location = var.region

  lifecycle {
    prevent_destroy = true
  }
}

resource "google_kms_crypto_key" "soc2_key" {
  count           = var.enable_soc2_compliance ? 1 : 0
  name            = "soc2-platform-key"
  key_ring        = google_kms_key_ring.soc2_keyring[0].id
  rotation_period = "7776000s" # 90 days

  lifecycle {
    prevent_destroy = true
  }
}
