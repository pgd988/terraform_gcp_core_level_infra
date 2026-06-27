variable "project_id" {
  description = "GCP Project ID"
  type        = string
}

variable "region" {
  description = "GCP Region"
  type        = string
  default     = "us-central1"
}

variable "zone" {
  description = "GCP Zone"
  type        = string
  default     = "us-central1-a"
}

variable "app_name" {
  description = "Application name prefix for app level resources"
  type        = string
  default     = "my-app"
}

variable "app_namespace" {
  description = "Kubernetes namespace where the application is hosted"
  type        = string
  default     = "app-namespace"
}

