# DevSecOps Security Pipeline

![Security Scan](https://github.com/yonchrist237/devsecops-security-pipeline/actions/workflows/security-scan.yml/badge.svg)
![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)

A reusable **shift-left security pipeline**: every push and PR is scanned for vulnerabilities, misconfigurations, and leaked secrets — with results in the GitHub Security tab and hard gates that block merges.

## 🔍 Scan Coverage

| Layer | Tool | Gate |
|---|---|---|
| Dependencies & filesystem CVEs | **Trivy** | CRITICAL = fail |
| Docker base images | **Trivy** (weekly cron) | CRITICAL/HIGH = fail |
| Leaked secrets in git history | **Gitleaks** | Any finding = fail |
| Terraform misconfigurations | **tfsec** | Any finding = fail |
| K8s admission policy examples | **OPA/Rego** | reference policies |
| Dashboard | GitHub Code Scanning (SARIF) | — |

## 🚀 Use It In Any Repo

Copy `.github/workflows/security-scan.yml` — zero config, works with any stack.

## 📁 Structure

```
├── .github/workflows/security-scan.yml
├── .github/dependabot.yml
├── policy/deny-privileged.rego    # OPA admission-control examples
├── docs/scan-strategy.md          # the full shift-left rationale
├── SECURITY.md                    # vulnerability disclosure policy
└── CHANGELOG.md
```

## 📊 Results

Findings appear under the repo's **Security → Code scanning alerts** tab via SARIF upload.

See [docs/scan-strategy.md](docs/scan-strategy.md) for the full strategy.

---

**Author:** Christian Tibeng · [MIT License](LICENSE)
