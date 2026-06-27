# Core Project Variables
variable "project_id" {
  description = "The GCP project ID where platform services will be deployed."
  type        = string
}

variable "region" {
  description = "The GCP region for platform services."
  type        = string
  default     = "europe-west1"
}

variable "zone" {
  description = "The GCP zone for zonal platform resources."
  type        = string
  default     = "europe-west1-b"
}

variable "environment" {
  description = "Environment identifier (e.g., dev, staging, prod)."
  type        = string
  default     = "platform"
}

# --- Feature Toggles ---

variable "enable_gke" {
  description = "Toggle GKE cluster deployment."
  type        = bool
  default     = false
}

variable "enable_gke_internals" {
  description = "Toggle internal GKE configuration (namespaces, RBAC, etc.)."
  type        = bool
  default     = false
}

variable "enable_helm" {
  description = "Toggle Helm releases deployment on GKE."
  type        = bool
  default     = false
}

variable "enable_argocd" {
  description = "Toggle ArgoCD Helm deployment on GKE."
  type        = bool
  default     = false
}

variable "enable_kyverno" {
  description = "Toggle Kyverno policy engine deployment on GKE."
  type        = bool
  default     = false
}

variable "enable_lb" {
  description = "Toggle Cloud Load Balancer deployment."
  type        = bool
  default     = false
}

variable "enable_app_vm" {
  description = "Toggle Application VM deployment."
  type        = bool
  default     = false
}

variable "enable_db_vm" {
  description = "Toggle Database VM deployment."
  type        = bool
  default     = false
}

variable "enable_rmq_vm" {
  description = "Toggle RabbitMQ VM deployment."
  type        = bool
  default     = false
}

variable "enable_redis_vm" {
  description = "Toggle Redis VM deployment."
  type        = bool
  default     = false
}

variable "enable_monitoring_vm" {
  description = "Toggle Monitoring VM deployment."
  type        = bool
  default     = false
}

variable "enable_gitlab_vm" {
  description = "Toggle GitLab CE VM deployment."
  type        = bool
  default     = false
}

variable "enable_gitlab_runner_vm" {
  description = "Toggle GitLab Runner VM deployment."
  type        = bool
  default     = false
}

variable "enable_soc2_compliance" {
  description = "Toggle SOC2 org policies, confidential computing, and CMEK constraints."
  type        = bool
  default     = false
}

variable "enable_workload_identity" {
  description = "Toggle GKE Workload Identity Federation."
  type        = bool
  default     = true
}

variable "enable_dataplane_v2" {
  description = "Toggle GKE Dataplane V2 (ADVANCED_DATAPATH eBPF architecture)."
  type        = bool
  default     = true
}

# --- GKE Configuration Parameters ---

variable "gke_cluster_name" {
  description = "The name of the GKE cluster."
  type        = string
  default     = "platform-cluster"
}

variable "main_domain" {
  description = "Main domain for ingress and platform routing."
  type        = string
  default     = "example.com"
}

variable "app_namespace" {
  description = "Kubernetes namespace for application deployments."
  type        = string
  default     = "apps"
}

variable "argocd_git_repo_url" {
  description = "Git repository URL for ArgoCD bootstrap."
  type        = string
  default     = "https://github.com/example/argocd-config.git"
}

variable "argocd_ssh_key_ready" {
  description = "Whether the ArgoCD SSH key secret is pre-populated in cluster."
  type        = bool
  default     = false
}

variable "gke_default_pool_min_count" {
  description = "Min nodes for default GKE pool."
  type        = number
  default     = 1
}

variable "gke_default_pool_max_count" {
  description = "Max nodes for default GKE pool."
  type        = number
  default     = 3
}

variable "gke_default_pool_machine_type" {
  description = "Machine type for default GKE pool."
  type        = string
  default     = "e2-medium"
}

variable "gke_default_pool_disk_size" {
  description = "Disk size in GB for default GKE pool nodes."
  type        = number
  default     = 50
}

variable "gke_default_pool_env_label" {
  description = "Environment label for default GKE pool nodes."
  type        = string
  default     = "default"
}

variable "gke_apps_pool_min_count" {
  description = "Min nodes for apps GKE pool."
  type        = number
  default     = 1
}

variable "gke_apps_pool_max_count" {
  description = "Max nodes for apps GKE pool."
  type        = number
  default     = 5
}

variable "gke_apps_pool_machine_type" {
  description = "Machine type for apps GKE pool."
  type        = string
  default     = "e2-standard-2"
}

variable "gke_apps_pool_disk_size" {
  description = "Disk size in GB for apps GKE pool nodes."
  type        = number
  default     = 100
}

variable "gke_apps_pool_env_label" {
  description = "Environment label for apps GKE pool nodes."
  type        = string
  default     = "apps"
}

# --- VM Configuration Parameters ---

variable "vm_types" {
  description = "Machine types for VM instances."
  type        = map(string)
  default = {
    app           = "e2-medium"
    db            = "e2-medium"
    rmq           = "e2-medium"
    redis         = "e2-medium"
    monitoring    = "e2-medium"
    gitlab        = "e2-standard-4"
    gitlab_runner = "e2-medium"
  }
}

variable "vm_boot_disk_sizes" {
  description = "Boot disk sizes in GB for VM instances."
  type        = map(number)
  default = {
    app           = 50
    db            = 100
    rmq           = 50
    redis         = 50
    monitoring    = 50
    gitlab        = 100
    gitlab_runner = 50
  }
}

variable "ubuntu_image" {
  description = "Ubuntu OS boot image for VMs."
  type        = string
  default     = "ubuntu-os-cloud/ubuntu-2204-lts"
}

# --- Load Balancer & RabbitMQ Parameters ---

variable "lb_cert_trigger" {
  description = "Trigger string for LB SSL certificate recreation."
  type        = string
  default     = "1"
}

variable "lb_health_check_port" {
  description = "Port used by load balancer backend health checks."
  type        = number
  default     = 80
}

variable "rmq_admin_domain" {
  description = "Domain name for RabbitMQ management UI ingress."
  type        = string
  default     = "rmq.example.com"
}

variable "rmq_admin_port" {
  description = "Port for RabbitMQ management UI."
  type        = number
  default     = 15672
}

variable "kyverno_mode" {
  description = "Kyverno enforcement mode (Audit or Enforce)."
  type        = string
  default     = "Audit"
}
