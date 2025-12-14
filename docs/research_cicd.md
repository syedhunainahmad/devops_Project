# Research: CI/CD tools comparison and pipeline metrics

This document outlines a short comparative analysis of CI/CD tools and pointers for capturing pipeline performance metrics.

1) CI/CD tools comparison
- Jenkins: highly extensible, self-hosted, many plugins, requires maintenance.
- GitHub Actions: hosted, tightly integrated with GitHub, easy to configure with workflows, built-in runner ecosystem.
- GitLab CI: integrated with GitLab, good for self-hosted or SaaS.

2) Security scanning and code quality
- SonarQube: on-prem or cloud instance; requires server for full analysis.
- Trivy: fast container image scanner; easy to run in CI.

3) Capturing performance metrics
- Measure: queue time, checkout time, build time, test time, scan time, deploy time.
- Use the CI provider's metrics API (Jenkins metrics plugin, GitHub Actions REST API) to collect data.

4) Suggested experiment
- Run the provided GitHub Actions workflow on a branch and collect timings for each step using the GitHub Actions API. Compare across AWS/GCP runners if available.
