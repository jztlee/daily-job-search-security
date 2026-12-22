# Sanitized security architecture

The diagram focuses on the operator and cloud security path. Product data flows and third-party processors are summarized in the inventory without exposing identifiers or configuration values.

```mermaid
flowchart LR
  Portal[Live Cloudflare job-search portal]
  Okta[Okta operator sign-in]
  IC[AWS Identity Center]
  TF[HCP Terraform]
  CT[CloudTrail]
  LP[Worker traces via Logpush]
  Ath[Athena investigation tables]
  Okta --> IC
  IC --> TF
  TF --> Portal
  Portal --> CT
  Portal --> LP
  CT --> Ath
  LP --> Ath
```

The portal is a small live Cloudflare Workers application. Cloudflare services include D1, R2, queues, and Worker bindings. The AWS security stack is a separate operator-controlled boundary. CloudTrail and Worker traces feed investigation storage and Athena tables. Terraform is used for the AWS baseline; Cloudflare, GitHub, and Okta configurations are inventoried with explicit plan-only or read-only limits where applicable.

