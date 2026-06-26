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

## Deployed Services
- **Google Secret Manager (GSM)**: API management and ID sharing secrets.
- **VPC & Subnets**: Custom VPC with isolated public and private subnets (`private_ip_google_access = true`).
- **Cloud NAT & Cloud Router**: Secure outbound internet connectivity for private subnets.
- **Firewall Rules**: Internal communication, IAP SSH (`35.235.240.0/20`), ICMP, and GCP Health Checks (`130.211.0.0/22`, `35.191.0.0/16`).
- **Google Cloud Storage (GCS)**: Secure core storage bucket with versioning and uniform bucket-level access.
- **Artifact Registry**: Core container repository.
- **Organisation Governance**: Project metadata and baseline organization policy documentation.
