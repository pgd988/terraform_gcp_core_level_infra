terraform {
  backend "gcs" {
    # Bucket name will be passed via -backend-config="bucket=<YOUR_STATE_BUCKET_NAME>" during init
    prefix = "terraform/state/app"
  }
}
