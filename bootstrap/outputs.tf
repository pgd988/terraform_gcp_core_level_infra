output "state_bucket_name" {
  description = "The name of the created state GCS bucket."
  value       = google_storage_bucket.state_bucket.name
}

output "state_bucket_url" {
  description = "The url of the created state GCS bucket."
  value       = google_storage_bucket.state_bucket.url
}
