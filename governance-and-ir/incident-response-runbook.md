# Containment-first incident response runbook

## Declare and preserve

Record UTC time, incident commander, affected engine/task identifiers, and activation reason. Preserve CloudTrail, Cloudflare Logpush, IdP, model gateway, and audit-chain evidence in the KMS-encrypted archive. Do not alter source logs during triage.

## Contain

1. Trip the affected per-engine kill switch.
2. Revoke active task tokens for the affected agent class.
3. Disable the relevant tool-broker route and rotate the impacted signing key.
4. Apply a temporary edge deny rule for the affected operator route if needed.
5. Confirm each action in the tamper-evident audit chain.

## Triage, recover, learn

Correlate failed authentication, refused operator calls, tool scopes, egress destinations, prompt/output hashes, and model version. Rebuild from a reviewed commit, verify IaC policy gates, run a canary task, re-enable gradually, and document root cause and owners. Never include secrets, customer data, or unredacted tokens in the incident record.
