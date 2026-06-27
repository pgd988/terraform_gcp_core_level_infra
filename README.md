# GCP Core Level Infrastructure Deployment

This repository manages the foundational Core Level Infrastructure for Google Cloud Platform (GCP). It deploys and configures networking, security, storage, artifact registries, organization policies, and secret management.

## Architectural Highlight: Decoupled Cross-Repository State Sharing via GSM

Instead of exposing Terraform state files directly to application or platform repositories (via `terraform_remote_state`), this core infrastructure repository **exports all essential resource IDs directly into Google Secret Manager (GSM)**.

Downstream repositories can consume core resources cleanly and securely by referencing these secrets:
- `core-infra-vpc-id`
- `core-infra-vpc-name`
- `core-infra-public-subnet-id`
- `core-infra-private-subnet-id`
- `core-infra-gcs-bucket-name`
- `core-infra-artifact-registry-id`

### Example Downstream Usage:
```hcl
data "google_secret_manager_secret_version" "vpc_id" {
  secret = "core-infra-vpc-id"
}

resource "google_compute_instance" "app" {
  # Uses the core VPC ID securely without state coupling
  network = data.google_secret_manager_secret_version.vpc_id.secret_data
  # ...
}
```

## Getting Started

### 1. Terraform State Backend Initialization
State is stored centrally in Google Cloud Storage (GCS) as defined in `backend.tf`. Because Terraform backend blocks do not allow variables, you must initialize the backend by passing your bucket name via `-backend-config`:

```bash
terraform init -backend-config="bucket=YOUR_TFSTATE_BUCKET_NAME"
```

Alternatively, you can edit `backend.tf` directly and uncomment the `bucket` attribute.

### 2. API Management
GCP APIs are explicitly enabled and managed in `apis.tf`. You can toggle API management via the `manage_apis` variable. By default, `disable_on_destroy = false` is configured to ensure that tearing down infrastructure does not accidentally disable APIs used by other resources in the project.

### 3. Deletion Protection
To safeguard core infrastructure against accidental destroy operations, **deletion protection is enabled by default** across all created objects (VPC, Subnets, GCS Buckets, Artifact Registries, GSM Secrets).
This can be toggled via the variable `enable_deletion_protection` in `terraform.tfvars`.

## 🗂️ Repository Structure & Multi-Tier Architecture

This repository is organized into distinct layers to enforce strict separation of concerns, independent lifecycle management, and decoupled state sharing.

```text
.
├── bootstrap/          # 0️⃣ State Bootstrap Provisioner
├── [Root *.tf]         # 1️⃣ Core Infrastructure Layer
├── platform_level/     # 2️⃣ Platform Shared Services Layer
└── app_level/          # 3️⃣ Application Observability & Storage Layer
```

### 1️⃣ Core Infrastructure Layer (Root Directory `./`)
Manages foundational network, security, and storage infrastructure required by all downstream projects.
- **Key Resources**: VPC & Subnets ([network.tf](./network.tf)), Cloud NAT/Router, Core Firewall Rules ([firewall.tf](./firewall.tf)), Core Storage Bucket ([storage.tf](./storage.tf)), Container Artifact Registry ([artifact_registry.tf](./artifact_registry.tf)), and API enablement ([apis.tf](./apis.tf)).
- **State Export**: Publishes `core-infra-*` IDs (VPC, Subnets, Buckets) into Google Secret Manager ([gsm_outputs.tf](./gsm_outputs.tf)).

### 2️⃣ Platform Shared Services Layer (`platform_level/`)
Consumes foundational network IDs from GSM and deploys shared platform workloads.
- **Key Resources**: VPC-native GKE Clusters ([gke.tf](./platform_level/gke.tf)) with Customer-Managed KMS keys for Application-Layer Secrets Encryption ([kms.tf](./platform_level/kms.tf)), Cloud SQL instances, Cloud Redis cache, Cloud Functions v2, RabbitMQ VM instance groups ([vms.tf](./platform_level/vms.tf)), and GitOps/Governance tools (ArgoCD, Kyverno, Helm releases).
- **State Export**: Publishes `platform-gke-cluster-name` into Google Secret Manager ([gsm_outputs.tf](./platform_level/gsm_outputs.tf)).

### 3️⃣ Application Observability & Storage Layer (`app_level/`)
Consumes Core and Platform IDs from GSM to manage application-focused reliability and storage constructs active by default.
- **Key Resources**: Application Backup Storage Buckets ([storage.tf](./app_level/storage.tf)), Log-based Observability Metrics ([metrics.tf](./app_level/metrics.tf)), GCS Log Routing Sinks ([logging.tf](./app_level/logging.tf)), Cloud Monitoring Dashboards ([monitoring.tf](./app_level/monitoring.tf)), Alerting Policies ([alerts.tf](./app_level/alerts.tf)), and Site Reliability Engineering 99.9% Availability SLOs ([sre.tf](./app_level/sre.tf)).

### 0️⃣ State Bootstrap Provisioner (`bootstrap/`)
A dedicated subproject resolving the remote backend chicken-and-egg problem by provisioning the centralized remote GCS state bucket using local state, followed by state migration via `terraform init -migrate-state`.

---

## 🔒 Accidental Deletion & Status Change Protection
Across all layers, critical resources (VPCs, GKE clusters, databases, buckets, monitoring SLOs) enforce explicit safeguards (`lifecycle { prevent_destroy = true }` and `deletion_protection = true`). This prevents operational terraform runs or accidental variable toggles from causing destructive outages.
