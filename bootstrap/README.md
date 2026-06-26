# State Bucket Bootstrapping Workflow

This directory contains a minimal Terraform configuration designed to solve the **"Chicken-and-Egg" State Backend Bootstrapping Problem**.

## Workflow

### Phase 1: Provision Bucket via Local State
1. Navigate to this directory:
   ```bash
   cd bootstrap
   ```
2. Copy `terraform.tfvars.example` to `terraform.tfvars` and set your GCP project ID and desired globally unique state bucket name.
3. Initialize and apply using local state:
   ```bash
   terraform init
   terraform apply
   ```

### Phase 2: Migrate Bootstrap State to GCS
1. Open `backend.tf` and uncomment the `backend "gcs"` block.
2. Run `terraform init` with the `-migrate-state` flag:
   ```bash
   terraform init -migrate-state -backend-config="bucket=YOUR_STATE_BUCKET_NAME"
   ```
3. Confirm `yes` when prompted by Terraform to copy the local `terraform.tfstate` into your GCS bucket.

### Phase 3: Initialize Root Infrastructure Repo
1. Return to the main project root:
   ```bash
   cd ..
   ```
2. Initialize the main core infrastructure state pointing to the newly created bucket:
   ```bash
   terraform init -backend-config="bucket=YOUR_STATE_BUCKET_NAME"
   ```
