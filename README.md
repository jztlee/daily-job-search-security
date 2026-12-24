# AI Agent Cloud Security Architecture

Production-oriented security engineering patterns for a multi-agent SaaS platform. This repository is a sanitized, runnable reference implementation: it contains no customer data, private source code, real endpoints, credentials, account identifiers, or exact spend figures.

## What this demonstrates

- Trust boundaries for planner, specialist, reviewer, and operator agents.
- Short-lived, task-scoped authorization instead of standing agent keys.
- Prompt/output guardrails, egress allowlists, canary detection, kill switches, and deny-and-log enforcement.
- Tamper-evident SHA-256 audit records and signed inter-agent draft envelopes.
- Terraform patterns for AWS Organizations, IAM Identity Center federation, GuardDuty, Security Hub, Config, Access Analyzer, KMS/S3 log retention, Athena, Cloudflare edge controls, and GitHub OIDC.
- Lambda/Athena detection engineering and DevSecOps policy gates.

## Repository map

| Area | Purpose |
| --- | --- |
| [`docs/architecture.md`](docs/architecture.md) | System diagrams and control mappings |
| [`ai-agent-security/`](ai-agent-security/) | Runnable Python guardrail reference implementation |
| [`terraform/`](terraform/) | Sanitized HCP Terraform patterns |
| [`detection-engineering/`](detection-engineering/) | Lambda detector, SQL hunting queries, and tests |
| [`ci-cd-devsecops/`](ci-cd-devsecops/) | GitHub Actions, OPA, and encrypted backup patterns |
| [`governance-and-ir/`](governance-and-ir/) | Incident response and governance templates |

## Run the reference implementation

```bash
cd ai-agent-security
python3 -m venv .venv && source .venv/bin/activate
pip install -r requirements.txt
pytest -q
```

The implementation is intentionally provider-neutral. Terraform files are patterns and require environment-specific review before deployment. Every identifier in IaC is an obvious placeholder such as `123456789012`, `o-example12345`, `example.okta.com`, and `example-security-logs`.

## Verification

```bash
pytest -q ai-agent-security detection-engineering
terraform fmt -check -recursive terraform
gitleaks detect --source . --no-banner
```

## Scope and disclosure

This is a portfolio artifact representing security engineering responsibilities at a high level. It does not reproduce Velteca LLC source code, production configurations, internal business logic, customer/user information, or operational secrets. See [`governance-and-ir/trust-page-template.md`](governance-and-ir/trust-page-template.md) and [`governance-and-ir/security.txt`](governance-and-ir/security.txt) for public disclosure templates.
## Existing portfolio material

The existing portal-focused inventory, case study, role map, and limits documents are preserved in `docs/` and were reviewed for sanitization before integration.
