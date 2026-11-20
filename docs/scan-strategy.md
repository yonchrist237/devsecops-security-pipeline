# Scan Strategy — Shift Left

| Stage | Tool | Scope | Gate |
|---|---|---|---|
| Commit / PR | Gitleaks | Full git history for secrets | Hard fail on any finding |
| PR | Trivy (fs) | Dependencies, lockfiles, IaC | CRITICAL = hard fail |
| PR | tfsec | Terraform misconfigurations | Any finding = fail |
| Nightly/weekly | Trivy (image) | Base images in use | CRITICAL/HIGH = fail |
| Always | Dependabot | Dependency drift | Auto-PRs, human review |

## Why SARIF?

SARIF results upload to the **GitHub Security tab** → Code Scanning Alerts,
giving a single dashboard for findings across every repo that uses this pipeline.

## Extending

Drop `.github/workflows/security-scan.yml` into any repo — it is stack-agnostic
(Node.js, Python, Go, Terraform, Docker…).
