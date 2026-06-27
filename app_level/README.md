# Application Level Infrastructure (`app_level`)

This directory contains the **Application Layer** Terraform configuration, managing application-specific resources deployed on top of the **Core** and **Platform** layers.

---

## 🏛️ Architecture & Key Concepts

### 1. Decoupled State Consumption (Google Secret Manager)
Instead of relying on coupled `terraform_remote_state` state files, this layer discovers upstream infrastructure dynamically by consuming resource IDs published to **Google Secret Manager (GSM)** ([data.tf](file:///Users/pgd988/den/chrono_repos/tmp/terraform_gcp_core_level_infra/app_level/data.tf)):
- **Core Secrets**: `core-infra-vpc-id`, `core-infra-vpc-name`, `core-infra-private-subnet-id`
- **Platform Secrets**: `platform-gke-cluster-name`

### 2. Managed Resources
- **Storage Buckets ([storage.tf](file:///Users/pgd988/den/chrono_repos/tmp/terraform_gcp_core_level_infra/app_level/storage.tf))**: Dedicated GCS bucket for application backups (`*-backups`), equipped with automated 30-day retention cleanup rules.
- **Observability Metrics ([metrics.tf](file:///Users/pgd988/den/chrono_repos/tmp/terraform_gcp_core_level_infra/app_level/metrics.tf))**: Custom log-based metrics tracking error rates inside the container namespace.
- **Log Routing Sinks ([logging.tf](file:///Users/pgd988/den/chrono_repos/tmp/terraform_gcp_core_level_infra/app_level/logging.tf))**: Exports container logs to cloud storage for audit and compliance.
- **Monitoring Dashboards ([monitoring.tf](file:///Users/pgd988/den/chrono_repos/tmp/terraform_gcp_core_level_infra/app_level/monitoring.tf))**: Cloud Monitoring performance dashboards tracking GKE CPU and memory utilization.
- **Alert Policies ([alerts.tf](file:///Users/pgd988/den/chrono_repos/tmp/terraform_gcp_core_level_infra/app_level/alerts.tf))**: Alerting rules triggering notifications on error spikes.
- **SRE & SLOs ([sre.tf](file:///Users/pgd988/den/chrono_repos/tmp/terraform_gcp_core_level_infra/app_level/sre.tf))**: Custom service tracking and 99.9% rolling availability SLO definitions.

### 3. Accidental Deletion Protection
Following repository standards, key managed resources enforce strict deletion protection using `lifecycle { prevent_destroy = true }`. This ensures application backups, SLOs, alert policies, and dashboards cannot be accidentally destroyed during operational terraform runs.

---

## 🚀 Getting Started

1. Initialize Terraform pointing to your remote state bucket:
   ```bash
   terraform init -backend-config="bucket=YOUR_STATE_BUCKET_NAME"
   ```
2. Copy configuration template:
   ```bash
   cp terraform.tfvars.example terraform.tfvars
   ```
3. Validate and deploy:
   ```bash
   terraform validate
   terraform plan
   terraform apply
   ```
