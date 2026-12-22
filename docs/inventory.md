# Security program inventory

This inventory describes the program behind a small, live Cloudflare job-search portal. It is a sanitized summary, not a dump of the private application repository. Items marked as planned, lab, unverified, or not on `main` retain that status.

## Product security

- Asset inventory and data-flow notes, including the portal, Workers, D1, R2, queues, third-party APIs, and operator boundaries.
- Portal threat model and search-team engine threat model.
- Host-only session cookie, expiry, session list, and optional password MFA.
- Password sign-in rate limits.
- Cloudflare Access on operator paths where applicable.
- Scoped search-team keys with deny-and-log behavior. First-deny revoke is intentionally not enabled because it would break onboarding and normal product operation.
- Resume uploads are checked from file bytes, accept PDF or DOCX only, cap files at 10 MB, and refuse hostile features. This is not a full malware scanning service.
- Stripe webhook HMAC verification and replay protection.
- Structured logs with redaction.
- Operator security dashboard.
- Rate limits, a spend ceiling, and an audit hash chain.
- Egress allowlist and output checks.
- Circuit breakers and signed handoffs.
- Public `security.txt`, disclosure policy, and [trust page](https://dailyjobsearch.app/trust/).

## Identity and corporate security

- Okta Integrator org with administrator MFA and passkey support.
- AWS account baseline, root MFA, and an armed $50 monthly budget threshold. The alert email is not claimed as received.
- AWS Organizations and SCP controls blocking account leave and close.
- IAM Identity Center federated to Okta.
- Access ownership register and quarterly review process. Live access certification is not claimed as finished.
- 1Password for operator secrets.

## Cloud and detection

- HCP Terraform for the AWS security stack.
- Cloudflare, GitHub, and Okta Terraform inventories, with plan-only/read-only boundaries where stated.
- CloudTrail to a private KMS-protected S3 bucket.
- Worker traces to Logpush.
- Athena investigation tables.
- GuardDuty, Security Hub, Config, and Access Analyzer.
- HIGH and CRITICAL Security Hub mail triage.
- Encrypted off-site D1 copies and a local restore drill.

## CI and code security

- Private-repository CI plan.
- Policy gate for public buckets, wildcard IAM, and unencrypted storage.
- gitleaks, an SBOM fixture, and pinned Actions.
- GitHub OIDC read-only AWS role, with no long-lived CI keys.
- Dependabot.
- CodeQL seeded cases ran on an open pull request and are not on `main` yet.

## AI security

- Engine threat model: posting text is data, not instructions.
- Fixture red team with 9 cases, 5 traps flagged, and 0 followed.
- Local LLM review that fails closed on reviewer errors.
- Local MCP gateway lab.
- Okta Open Source MCP for operator read access only. This is not Okta Managed MCP and is not a customer product.
- AI governance mapping, not a compliance claim.

## Incident practice

- Detection rules on current portal logs.
- Incident runbook.
- Local game day using `Example Corp`.
- Alert triage notes.

