# Cloud KMS configuration for GKE Application-Layer Secrets Encryption
# Active by default to ensure secure encryption of Kubernetes secrets in etcd

data "google_project" "project" {
  project_id = var.project_id
}

resource "google_kms_key_ring" "gke_keyring" {
  name     = "gke-app-secrets-keyring"
  location = var.region

  lifecycle {
    prevent_destroy = true
  }
}

resource "google_kms_crypto_key" "gke_secrets_key" {
  name            = "gke-app-secrets-key"
  key_ring        = google_kms_key_ring.gke_keyring.id
  rotation_period = "7776000s" # 90 days

  lifecycle {
    prevent_destroy = true
  }
}

# Grant GKE Service Agent encryption/decryption permissions for Application-Layer Secrets Encryption
resource "google_kms_crypto_key_iam_member" "gke_robot_kms_binding" {
  crypto_key_id = google_kms_crypto_key.gke_secrets_key.id
  role          = "roles/cloudkms.cryptoKeyEncrypterDecrypter"
  member        = "serviceAccount:service-${data.google_project.project.number}@container-engine-robot.iam.gserviceaccount.com"
}

# Grant Compute Engine Service Agent encryption/decryption permissions for node boot disks
resource "google_kms_crypto_key_iam_member" "gke_compute_kms_binding" {
  crypto_key_id = google_kms_crypto_key.gke_secrets_key.id
  role          = "roles/cloudkms.cryptoKeyEncrypterDecrypter"
  member        = "serviceAccount:service-${data.google_project.project.number}@compute-system.iam.gserviceaccount.com"
}
