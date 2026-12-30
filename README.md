# DevSecOpsSecurityLabs

DevSecOps security practice repository featuring side-by-side `vulnerable/` and `remediated/` labs for Docker, Kubernetes, and Terraform under `devendra0905`.

## Repository Structure

* `.github/` — Centralized configuration and reusable GitHub Actions workflows connected to `CentralGitHubWorkflow`.
* `docker-security/` — Container hardening comparisons
  * `vulnerable/Dockerfile` — Insecure Dockerfile example for scanning
  * `remediated/Dockerfile` — Hardened Dockerfile (non-root, pinned image, minimal surface)
* `kubernetes-security/` — Kubernetes pod security comparisons
  * `vulnerable/pod.yaml` — Insecure Pod manifest example
  * `remediated/pod.yaml` — Hardened Pod manifest with securityContext and least privilege
* `terraform-security/` — IaC security comparisons
  * `vulnerable/main.tf` — Insecure Terraform configuration example
  * `remediated/main.tf` — Hardened Terraform configuration
* `docs/` — Supporting documentation and command references
  * `DevSecOpsSecurityLabs-commands.txt` — Hadolint, Trivy, tfsec, Checkov, Gitleaks, and K8s security commands
* `README.md` — Project overview and documentation
* `releasenotes.md` — Release notes and update history

## Branch Strategy

* `master` — protected production/main branch
* `release` — working branch for changes and Pull Requests
* `gh-pages` — auto-generated release notes site

## Quick Start

    hadolint docker-security/remediated/Dockerfile
    trivy config kubernetes-security/remediated/pod.yaml
    tfsec terraform-security/remediated/

For any query, please contact: [singh.devops2107@gmail.com](mailto:singh.devops2107@gmail.com)
