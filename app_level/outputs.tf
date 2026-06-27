output "app_backup_bucket_name" {
  description = "Name of the application backup GCS bucket"
  value       = google_storage_bucket.app_backup_bucket.name
}


output "consumed_vpc_name" {
  description = "The Core VPC name retrieved from Google Secret Manager"
  value       = local.vpc_name
}
