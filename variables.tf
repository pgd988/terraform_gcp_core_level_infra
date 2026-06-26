variable "project_id" {
  description = "The GCP project ID where core infrastructure will be deployed."
  type        = string
}

variable "region" {
  description = "The target GCP region for deploying resources."
  type        = string
  default     = "europe-west1"
}

variable "zone" {
  description = "The target GCP zone for zonal resources."
  type        = string
  default     = "europe-west1-b"
}

variable "environment" {
  description = "Environment identifier (e.g., core, prod)."
  type        = string
  default     = "core"
}

variable "org_id" {
  description = "The GCP Organization ID (optional, used for organization policies)."
  type        = string
  default     = ""
}

variable "network_name" {
  description = "The name of the core VPC network."
  type        = string
  default     = "core-vpc"
}

variable "public_subnet_cidr" {
  description = "CIDR block for the public subnet."
  type        = string
  default     = "10.0.1.0/24"
}

variable "private_subnet_cidr" {
  description = "CIDR block for the private subnet."
  type        = string
  default     = "10.0.2.0/24"
}

variable "gcs_bucket_name" {
  description = "Globally unique name for the core GCS storage bucket."
  type        = string
}

variable "artifact_registry_repo_id" {
  description = "The ID of the Artifact Registry repository."
  type        = string
  default     = "core-artifacts"
}

variable "enable_deletion_protection" {
  description = "Whether deletion protection is enabled on core resources (preventing accidental destroy)."
  type        = bool
  default     = true
}

variable "manage_apis" {
  description = "Whether Terraform should explicitly enable and manage GCP APIs."
  type        = bool
  default     = true
}

variable "enabled_apis" {
  description = "List of GCP APIs to enable explicitly."
  type        = list(string)
  default = [
    "compute.googleapis.com",
    "secretmanager.googleapis.com",
    "storage.googleapis.com",
    "artifactregistry.googleapis.com",
    "cloudresourcemanager.googleapis.com",
    "iam.googleapis.com",
    "serviceusage.googleapis.com",
    "iamcredentials.googleapis.com", # Workload Identity Federation Credentials
    "sts.googleapis.com",            # Security Token Service (Workload Identity)
    "cloudkms.googleapis.com",       # Cloud Key Management Service
    "cloudasset.googleapis.com",     # Cloud Asset Inventory
    "logging.googleapis.com",
    "monitoring.googleapis.com",
    "orgpolicy.googleapis.com",
    "oslogin.googleapis.com",
    "pubsub.googleapis.com",
    "dns.googleapis.com",
    "cloudbuild.googleapis.com",
    "sqladmin.googleapis.com",
    "redis.googleapis.com",
    "servicenetworking.googleapis.com",
    "container.googleapis.com",
    "cloudfunctions.googleapis.com",
    "run.googleapis.com",
    "eventarc.googleapis.com"
  ]
}
