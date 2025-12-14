# Artifact management strategy

This document outlines a simple artifact management strategy for the project.

Options:
- Docker images: store in Docker Hub, GitHub Container Registry, or private registry. CI should publish images only from protected branches and using repository secrets.
- Terraform modules/state: use remote backends (S3/GCS/Azure Blob) and lock state (DynamoDB for AWS) for team collaboration.
- Application artifacts (Python wheels, JARs): publish to repository manager (Nexus, Artifactory) or GitHub Packages.

Guidelines:
- Sign and scan artifacts before publishing (Trivy, Clair).
- Tag images with semantic versions and CI build numbers.
- Keep an immutable artifact store for reproducibility.
