PYTHON=python3
VENV=.venv
ANSIBLE_LINT_IMAGE=cytopia/ansible-lint:6.11.0

.PHONY: venv install test lint ansible-lint-container tf-validate docker-build clean

venv:
	@$(PYTHON) -m venv $(VENV) && echo "Created virtualenv at $(VENV)"

install: venv
	@. $(VENV)/bin/activate && pip install --upgrade pip && pip install -r requirements-dev.txt

test:
	@. $(VENV)/bin/activate && PYTHONPATH=apps/sample-app pytest -q

lint:
	@. $(VENV)/bin/activate && flake8

# Run ansible-lint locally (requires ansible and ansible-lint in venv). Prefer the containerized target below when
# you want reproducible results without dealing with local Ansible dependency hell.
ansible-lint:
	@. $(VENV)/bin/activate && ansible-lint ansible/playbooks -v || true

# Containerized ansible-lint (recommended): runs cytopia/ansible-lint to avoid local Python/Ansible dependency issues.
ansible-lint-container:
	docker run --rm -v "$(shell pwd)":/workdir -w /workdir $(ANSIBLE_LINT_IMAGE) ansible-lint ansible/playbooks -v

# Terraform validation (init with backend=false for local validation)
tf-validate:
	@cd infrastructure/terraform && terraform init -backend=false && terraform fmt -check -recursive && terraform validate || true

# Build the sample app Docker image (for CI/local testing)
docker-build:
	docker build -t sample-app:local apps/sample-app

clean:
	rm -rf $(VENV) .pytest_cache