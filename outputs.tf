output "vpc_id" {
  description = "The ID of the core VPC network."
  value       = google_compute_network.core_vpc.id
}

output "vpc_name" {
  description = "The name of the core VPC network."
  value       = google_compute_network.core_vpc.name
}

output "public_subnet_id" {
  description = "The ID of the core public subnet."
  value       = google_compute_subnetwork.public_subnet.id
}

output "private_subnet_id" {
  description = "The ID of the core private subnet."
  value       = google_compute_subnetwork.private_subnet.id
}

output "gcs_bucket_url" {
  description = "The url of the core GCS bucket."
  value       = google_storage_bucket.core_bucket.url
}

output "artifact_registry_id" {
  description = "The ID of the Artifact Registry repository."
  value       = google_artifact_registry_repository.core_repo.id
}

output "gsm_secret_ids" {
  description = "Map of resource keys to their GSM secret names storing the IDs."
  value = {
    for k, s in google_secret_manager_secret.core_secrets : k => s.secret_id
  }
}
