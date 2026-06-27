module "gke_cluster" {
  source = "./modules/gke_cluster"

  create_cluster                = var.enable_gke
  project_id                    = var.project_id
  region                        = var.region
  zone                          = var.zone
  cluster_name                  = var.gke_cluster_name
  network_id                    = local.vpc_id
  subnetwork_id                 = local.private_subnet_id
  cluster_secondary_range_name  = "pods-range"
  services_secondary_range_name = "services-range"
  main_domain                   = var.main_domain
  enable_workload_identity      = var.enable_workload_identity
  enable_dataplane_v2           = var.enable_dataplane_v2
  resource_labels               = local.common_labels

  kms_key_name              = google_kms_crypto_key.gke_secrets_key.id
  enable_confidential_nodes = var.enable_soc2_compliance

  depends_on = [
    google_kms_crypto_key_iam_member.gke_robot_kms_binding,
    google_kms_crypto_key_iam_member.gke_compute_kms_binding
  ]

  default_pool_min_count    = var.gke_default_pool_min_count
  default_pool_max_count    = var.gke_default_pool_max_count
  default_pool_machine_type = var.enable_soc2_compliance ? "n2d-standard-2" : var.gke_default_pool_machine_type
  default_pool_disk_size    = var.gke_default_pool_disk_size
  default_pool_env_label    = var.gke_default_pool_env_label

  apps_pool_min_count    = var.gke_apps_pool_min_count
  apps_pool_max_count    = var.gke_apps_pool_max_count
  apps_pool_machine_type = var.enable_soc2_compliance ? "n2d-standard-2" : var.gke_apps_pool_machine_type
  apps_pool_disk_size    = var.gke_apps_pool_disk_size
  apps_pool_env_label    = var.gke_apps_pool_env_label
}
