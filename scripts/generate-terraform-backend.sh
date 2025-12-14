#!/usr/bin/env bash
set -euo pipefail
# Generate a Terraform backend.tf for the AWS example from environment variables.
# Usage:
#   TF_BACKEND_BUCKET=your-bucket TF_BACKEND_KEY=path/to/terraform.tfstate TF_BACKEND_REGION=ap-south-1 ./scripts/generate-terraform-backend.sh

OUTFILE="infrastructure/terraform/aws/backend.tf"

: ${TF_BACKEND_BUCKET:?Please set TF_BACKEND_BUCKET}
: ${TF_BACKEND_KEY:?Please set TF_BACKEND_KEY}
: ${TF_BACKEND_REGION:?Please set TF_BACKEND_REGION}

cat > "$OUTFILE" <<EOF
terraform {
  backend "s3" {
    bucket = "${TF_BACKEND_BUCKET}"
    key    = "${TF_BACKEND_KEY}"
    region = "${TF_BACKEND_REGION}"
  }
}
EOF

echo "Generated $OUTFILE"
