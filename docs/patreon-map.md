# Patreon Security Engineer role map

| Patreon signal | Portfolio evidence |
| --- | --- |
| Threat models and risk tradeoffs | Portal and search-team threat models, upload boundaries, key revocation tradeoff, residual-risk limits |
| Application security | Session controls, password rate limits, webhook HMAC, replay protection, redacted logs, egress and output checks |
| Infrastructure and cloud security | AWS baseline in Terraform, Organizations and SCPs, KMS-protected CloudTrail storage, GuardDuty, Security Hub, Config, Access Analyzer |
| Identity and access | Okta administrator MFA and passkeys, Okta to AWS Identity Center federation, scoped search-team keys, OIDC read-only CI role |
| Write code for security | Local policy gate, gitleaks, SBOM fixture, pinned Actions, LLM review that fails closed, testable deny and revoke paths |
| Git and CI/CD | Private-repository CI plan, Dependabot, GitHub OIDC, CodeQL seeded pull-request case with its current not-on-main status |
| LLM tools and AI used for security | Prompt-injection model, 9-case fixture red team, local LLM review, local MCP gateway lab, approval before external sends |
| User uploads | Byte sniffing, PDF/DOCX-only handling, 10 MB cap, hostile-file refusal, short-lived signed access, explicit malware-scan limitation |
| Incident response | Current-log detections, CloudTrail and Worker traces, Athena investigation tables, Security Hub mail triage, runbook, Example Corp game day |
| Privacy and trust | Asset/data-flow inventory, redacted structured logs, public security.txt, disclosure policy, and trust-page link |

The project is useful interview evidence because it connects controls to product constraints. It does not claim Patreon-scale traffic, upload volume, or incident complexity.

