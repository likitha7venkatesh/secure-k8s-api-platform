# secure-k8s-api-platform
# Secure Cloud-Native API Platform (Docker & Kubernetes)

A minimal, security-hardened Python API demonstrating container hardening, Kubernetes least-privilege controls, and automated misconfiguration scanning in GitHub Actions.

## Security Controls Implemented
- **Hardened Container (`Dockerfile`):** Minimal `python:3.12-slim` image running as a non-root user (`appuser`).
- **Kubernetes Hardening (`k8s/deployment.yaml`):**
  - `runAsNonRoot: true`, `allowPrivilegeEscalation: false`, `readOnlyRootFilesystem: true`
  - All Linux capabilities dropped (`drop: ["ALL"]`)
  - Service account token automount disabled
  - Resource requests/limits and liveness probe configured
- **Network Segmentation (`k8s/networkpolicy.yaml`):** Default-deny ingress/egress policy allowing only traffic from `role: frontend` on port `8080`.
- **Automated Scanning (`.github/workflows/container-security.yml`):** Runs Trivy IaC/config scans on the Dockerfile and Kubernetes manifests on every push and pull request.
