Terraform notes
----------------

Provider pinning & lockfile
~~~~~~~~~~~~~~~~~~~~~~~~~~

For reproducible Terraform runs it's recommended to pin provider constraints in your modules or root module.

Example provider constraint in a module or root `required_providers` block:

```hcl
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 4.50.0, < 5.0.0"
    }
  }
}
```

After you select provider constraints, generate a lockfile for reproducible installs:

```bash
cd infrastructure/terraform
terraform init -backend=false
terraform providers lock -platform=linux_amd64 -platform=darwin_arm64
```

This will create `terraform.lock.hcl` capturing provider plugin checksums for the selected platforms.

Backend configuration
~~~~~~~~~~~~~~~~~~~~~

There is an example `backend.tf.example` under `infrastructure/terraform/aws/`. To create a real backend file from environment
variables use the helper script `scripts/generate-terraform-backend.sh`:

```bash
# Example
TF_BACKEND_BUCKET=my-terraform-state TF_BACKEND_KEY=devops-project/terraform.tfstate TF_BACKEND_REGION=ap-south-1 \
  ./scripts/generate-terraform-backend.sh

# Then run
cd infrastructure/terraform/aws
terraform init
```

Security note: Do not commit secrets or long-lived credentials. Use CI secrets and environment variables for automated pipelines.
