# Platform Level Infrastructure

This directory contains the **Platform Layer** Terraform configuration, managing shared application infrastructure, Kubernetes clusters, compute virtual machines, load balancing, and security compliance on top of the foundational **Core Level Infrastructure**.

---

## 🏛️ Architecture & Key Concepts

### 1. Decoupled State Consumption (Google Secret Manager)
Instead of relying on tightly coupled `terraform_remote_state` backends, this layer discovers core infrastructure dynamically by reading resource IDs published to **Google Secret Manager (GSM)** by the Core deployment ([data.tf](file:///Users/pgd988/den/chrono_repos/tmp/terraform_gcp_core_level_infra/platform_level/data.tf)):
- `core-infra-vpc-id` & `core-infra-vpc-name`
- `core-infra-public-subnet-id` & `core-infra-private-subnet-id`

### 2. Network Topology & Subnet Placement
Resources are strictly separated according to network security best practices:
- **Public Subnet**: Host for `gitlab_vm` (accessible externally).
- **Private Subnet**: Host for GKE cluster nodes and internal services (`app_vm`, `db_vm`, `rmq_vm`, `redis_vm`, `monitoring_vm`, `gitlab_runner_vm`).

### 3. Application-Layer Secrets Encryption (Cloud KMS)
Active by default ([kms.tf](file:///Users/pgd988/den/chrono_repos/tmp/terraform_gcp_core_level_infra/platform_level/kms.tf)), the platform deploys dedicated Customer-Managed Encryption Keys (CMEK) via Cloud KMS (`gke-app-secrets-keyring` / `gke-app-secrets-key` with 90-day rotation) to ensure Kubernetes secrets stored in `etcd` are always encrypted at the application layer. IAM bindings (`roles/cloudkms.cryptoKeyEncrypterDecrypter`) are automatically managed for GKE and Compute Engine service agents.

### 4. Accidental Status Change Protection
To prevent unintentional outages or data loss caused by accidental variable edits (e.g., toggling `enable_gke = false` or `enable_lb = false` by mistake), strict deletion protection is enforced across all feature modules:
- **`deletion_protection = true`**: Enabled natively on GKE clusters and Compute VMs.
- **`lifecycle { prevent_destroy = true }`**: Enforced on all foundational module resources (clusters, node pools, VMs, static IPs, load balancer URL maps/forwarding rules, and Helm releases).
*Note: To decommission or destroy an active service, deletion safeguards must be explicitly removed from the Terraform code first.*

---

## 📦 Module Organization (`./modules/`)

| Module | Description |
| :--- | :--- |
| **`compute_vm`** | Reusable factory for Compute Engine VMs with optional OS Login, Confidential Computing, and static IP allocation. |
| **`firewall`** | Platform firewall rules prefixed with `platform_*` (`platform_db_ingress`), active by default. |
| **`gke_cluster`** | VPC-native GKE cluster with secondary ranges (`pods-range`, `services-range`), Workload Identity, Application-Layer Encryption, and autoscaling node pools (`default-pool`, `apps-pool`). |
| **`gke_helm`** | Automated Helm deployments (`ingress-nginx-default`, `argocd`, `argo-rollouts`, `cluster-infra-mgmt`) referencing local repository charts. |
| **`gke_internals`** | Core Kubernetes namespaces (`app_ns`, `argocd_ns`, `argo_rollouts_ns`), NEG-annotated cluster services, and Secret Manager SSH key synchronization. |
| **`load_balancer`** | Classic HTTPS Load Balancer mapping global external static IPs and Google-managed SSL certificates to backend NEGs (Ingress Nginx, ArgoCD, RabbitMQ). |
| **`kyverno`** | Policy engine deployment managing Kubernetes admission controllers and governance rules. |

---

## 🎛️ Granular Feature Toggles

All platform components can be independently enabled or disabled via input variables defined in [variables.tf](file:///Users/pgd988/den/chrono_repos/tmp/terraform_gcp_core_level_infra/platform_level/variables.tf):

```hcl
enable_gke              = true  # Controls GKE cluster & node pools
enable_lb               = true  # Controls Classic HTTPS Load Balancer
enable_app_vm           = true  # Controls Application VM
enable_db_vm            = true  # Controls Database VM
enable_rmq_vm           = true  # Controls RabbitMQ VM & Instance Group
enable_redis_vm         = true  # Controls Redis VM
enable_monitoring_vm    = true  # Controls Monitoring VM
enable_gitlab_vm        = true  # Controls GitLab Instance (Public Subnet)
enable_gitlab_runner_vm = true  # Controls GitLab Runner VM (Private Subnet)
enable_soc2_compliance  = false # Enables SOC2 CMEK keys & Confidential Computing
enable_kyverno          = true  # Controls Kyverno policy engine
enable_helm             = true  # Controls Helm chart releases
enable_argocd           = true  # Controls ArgoCD ecosystem
enable_internals        = true  # Controls GKE namespace & service bootstrapping
```

---

## 🚀 Getting Started

1. **Initialize Terraform** (using your centralized GCS state bucket):
   ```bash
   terraform init -backend-config="bucket=YOUR_STATE_BUCKET_NAME"
   ```

2. **Configure Variables**:
   Copy the example environment configuration:
   ```bash
   cp terraform.tfvars.example terraform.tfvars
   ```
   Edit `terraform.tfvars` to match your GCP project ID, domain names, and desired feature flags.

3. **Validate & Plan**:
   ```bash
   terraform validate
   terraform plan
   ```

4. **Deploy**:
   ```bash
   terraform apply
   ```
