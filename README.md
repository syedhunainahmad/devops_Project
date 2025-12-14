## Ansible lint (reproducible via Docker)

If your local Python environment has conflicting Ansible package versions, you can run `ansible-lint` in a container. A helper script is provided at `scripts/ansible-lint-container.sh`.

From the repo root:

```bash
# Make script executable (once)
chmod +x ./scripts/ansible-lint-container.sh
./scripts/ansible-lint-container.sh
```

Or use the Makefile target:

```bash
make ansible-lint-container
```

This runs `cytopia/ansible-lint:latest` and lints `ansible/playbooks` without installing Ansible locally.

CI note: The project's CI workflow has been updated to use the same container image for Ansible linting so results are reproducible across environments.
# DevOps Project

This repository contains a small DevOps demo project with Terraform networking modules, Ansible playbooks, a sample application, and CI pipelines.

What I added and why
- A minimal Python Flask sample app in `apps/sample-app/` so CI/tests can run.
- A GitHub Actions CI workflow in `.github/workflows/ci.yml` to run tests, lint Ansible, and validate Terraform formatting.
- An Ansible inventory and simple playbook in `ansible/` for local testing.
- A `.gitignore` to avoid committing credentials and terraform state.

Quick start

1. Run the sample app locally:

   cd apps/sample-app
   python3 -m venv .venv
   . .venv/bin/activate
   pip install -r requirements.txt
   python app.py

2. Run tests:

   cd apps/sample-app
   . .venv/bin/activate
   pytest -q

3. Run Ansible playbook locally (requires Ansible):

   ansible-playbook -i ansible/inventories/hosts.ini ansible/playbooks/deploy.yml -c local

4. CI: GitHub Actions workflow runs tests, ansible-lint and terraform fmt/validate.

Notes

I added a `Makefile` with common targets: `make install`, `make test`, `make lint`, `make ansible-lint`, `make tf-validate` and `make playbook`.

Deployment and credentials (AWS example)
- The repository includes example Terraform modules and a safe `infrastructure/terraform/aws/example.tf` which wires the `aws_vpc` and `aws_eks` modules.
- To perform real provisioning you MUST:
   1. Configure a Terraform backend (see `infrastructure/terraform/aws/backend.tf.example`) — copy to `backend.tf` and fill values.
   2. Add GitHub repository secrets if using CI deploy:
       - `AWS_ACCESS_KEY_ID`
       - `AWS_SECRET_ACCESS_KEY`
       - `FAIL_ON_VULNS` (optional, set to `true` to fail CI on critical vulns)
       - `SONAR_HOST` and `SONAR_TOKEN` (optional for SonarQube)
   3. Trigger the manual deploy workflow in `.github/workflows/deploy.yml` or run terraform locally in `infrastructure/terraform/aws`.

Notes on safety
- The included AWS Terraform modules are intentionally small and default to a single node to limit cost. Review them before running `terraform apply` and do not commit credentials.
