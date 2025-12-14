# Research: IaC tools comparison

This document outlines a short comparative analysis between Terraform, CloudFormation and ARM Templates as required by the Project DevOps PDF.

1) Summary
- Terraform: multi-cloud, declarative, large community, ecosystem of providers and modules.
- CloudFormation: native AWS, deep integration with AWS services, supports macros and transforms, less friendly for multi-cloud.
- ARM Templates (Bicep / ARM): native Azure, powerful but verbose; Bicep simplifies ARM with better syntax.

2) Feature comparison table (high level)
- Multi-cloud support: Terraform=yes; CloudFormation=no; ARM=no.
- State management: Terraform=remote backends (S3/GCS/Azure Blob); CloudFormation maintains stacks; ARM via resource groups.
- Maturity / Ecosystem: Terraform=very large; CloudFormation/ARM=good within their cloud.

3) Suggested exercise for cost analysis
- Create identical minimal infra (VPC + 1 small node pool + 1 small DB) in AWS/GCP/Azure using the provider native tools and Terraform modules.
- Record resource counts and estimate monthly costs via each provider's pricing calculator.

4) References
- https://www.terraform.io/
- https://aws.amazon.com/cloudformation/
- https://learn.microsoft.com/azure/azure-resource-manager/
