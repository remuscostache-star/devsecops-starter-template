# DevSecOps Starter Template

A clean, production-oriented starter template demonstrating automated **Security-as-Code** gates across container build, Kubernetes deployment, and CI/CD pipelines.

## Architecture & Security Controls
* **Minimal Application (`app/server.py`):** Zero-dependency Python HTTP service exposing `/health` and `/api/status` to minimise third-party supply-chain exposure.
* **Hardened Container (`Dockerfile`):** Built on `python:3.12-slim` running as an unprivileged non-root user (`UID 10001`, `/sbin/nologin`) with a built-in container `HEALTHCHECK`.
* **Hardened Kubernetes Manifest (`k8s/deployment.yaml`):** Enforces `runAsNonRoot: true`, `readOnlyRootFilesystem: true`, `allowPrivilegeEscalation: false`, `capabilities.drop: ["ALL"]`, `seccompProfile: RuntimeDefault`, disabled service-account token automounting, and strict CPU/memory limits.
* **Policy-as-Code (`policies/security.rego`):** Custom OPA Rego policies validated via **Conftest** to block insecure Kubernetes deployments before release.
* **Automated CI/CD Security Gates (`.github/workflows/devsecops.yml`):**
  1. **Secret Scanning:** Gitleaks across full Git history.
  2. **Policy-as-Code:** Conftest Rego validation on Kubernetes manifests.
  3. **IaC & Container Config Scan:** Trivy `config` scan on `Dockerfile` and `k8s/`.
  4. **Image Vulnerability Gate:** Docker build followed by Trivy `image` scan failing on `CRITICAL` CVEs.
