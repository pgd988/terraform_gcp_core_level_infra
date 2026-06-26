variable "project_id" {
  description = "The GCP project ID where the state bucket will be created."
  type        = string
}

variable "region" {
  description = "The GCP region for the state bucket."
  type        = string
  default     = "europe-west1"
}

variable "bucket_name" {
  description = "The globally unique name for the Terraform state GCS bucket."
  type        = string
}
