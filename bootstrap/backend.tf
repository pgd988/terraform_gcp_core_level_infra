# Bootstrap Terraform Backend Migration Template
#
# STEP 1: Run 'terraform init' & 'terraform apply' initially using local HCL state.
# STEP 2: After the GCS bucket is created, uncomment the backend block below.
# STEP 3: Migrate local state to GCS by running:
#         terraform init -migrate-state -backend-config="bucket=YOUR_BUCKET_NAME"

# terraform {
#   backend "gcs" {
#     prefix = "terraform/state/bootstrap"
#   }
# }
