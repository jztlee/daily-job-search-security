# Architecture and control plane

## Multi-agent trust boundary and token flow

```mermaid
flowchart LR
  U[User request] --> G[API gateway / policy decision point]
  G --> P[Planner agent]
  P -->|scoped task token| S[Specialist agent]
  P -->|signed draft envelope| R[Reviewer agent]
  S --> T[Tool broker]
  T -->|allowlisted, auditable call| X[External service]
  R --> A[Approval / execution gate]
  A --> T
  K[Kill switch + revocation registry] -. denies .-> P
  K -. denies .-> S
  K -. denies .-> R
  AUD[Tamper-evident audit chain] <-- G
  AUD <-- T
```

The policy decision point mints a short-lived token bound to an agent, task, audience, permitted tools, and expiry. Agents never receive a standing cloud credential. Drafts crossing an agent boundary are signed and verified before use.

## Cloud, edge, and logging architecture

```mermaid
flowchart TB
  O[Operator] --> Z[Cloudflare Zero Trust Access + WAF]
  Z --> W[Cloudflare Workers / edge]
  W --> LP[Workers Logpush]
  O --> OK[Okta MFA + passkeys]
  OK --> IDC[AWS IAM Identity Center]
  IDC --> AWS[AWS security account]
  AWS --> CT[CloudTrail / Config / GuardDuty / Security Hub]
  LP --> S3[KMS-encrypted S3 log archive]
  CT --> S3
  S3 --> ATH[Athena workgroup + tables]
  ATH --> L[Python Lambda detector]
  L --> N[Sanitized alert sink]
```

## Control crosswalk

| Control | OWASP LLM Top 10 | NIST AI RMF | NIST SP 800-218A |
| --- | --- | --- | --- |
| Prompt injection filter and output validation | LLM01, LLM02, LLM05 | Govern, Map, Manage | PW.1, PW.8 |
| Scoped tokens, RBAC, kill switches | LLM06, LLM08 | Govern, Manage | PO.3, PW.4 |
| Egress allowlist and canary detection | LLM02, LLM06 | Map, Measure, Manage | PW.1, PW.7 |
| Signed inter-agent envelopes | LLM01, LLM08 | Govern, Map | PW.4, PW.7 |
| Hash-chained audit logs | LLM09, LLM10 | Measure, Manage | RV.1, RV.3 |
| Model/prompt pinning and integrity hashes | LLM03, LLM04 | Map, Measure | PS.2, PW.6 |
| Spend caps, rate limits, circuit breakers | LLM06, LLM10 | Measure, Manage | PW.8, RV.1 |
## Existing portal control path

The portal-focused documents describe Cloudflare edge controls, Okta operator sign-in, AWS IAM Identity Center, HCP Terraform, CloudTrail, Workers Logpush, and Athena as a separate operator-controlled boundary. They remain in the preserved inventory and case-study documents without exposing identifiers or configuration values.
