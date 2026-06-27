# Platform Level GCS Backend Configuration
# Note: To initialize this backend, pass your state bucket name via CLI:
# terraform init -backend-config="bucket=YOUR_STATE_BUCKET_NAME"

terraform {
  backend "gcs" {
    # bucket = "your-core-infra-tfstate-bucket"
    prefix = "terraform/state/platform"
  }
}
