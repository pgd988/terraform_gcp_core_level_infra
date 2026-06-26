# Terraform GCS Backend Configuration
# Note: Terraform backend configurations do not allow HCL variables.
# To initialize this backend, either:
# 1. Provide your bucket via CLI: terraform init -backend-config="bucket=YOUR_STATE_BUCKET_NAME"
# 2. Hardcode your bucket name below by uncommenting the bucket line.

terraform {
  backend "gcs" {
    # bucket = "your-core-infra-tfstate-bucket"
    prefix = "terraform/state/core"
  }
}
