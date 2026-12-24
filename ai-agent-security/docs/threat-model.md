# Agent threat model

## Assets and trust boundaries

Assets include user intent, system prompts, tool credentials, model outputs, audit evidence, and approval state. The planner, specialists, reviewer, tool broker, model provider, edge, and operator plane are separate trust zones. No agent is trusted to authorize its own external side effect.

## Threats and mitigations

| Threat | Mapping | Mitigation in this repository |
| --- | --- | --- |
| Prompt injection / instruction hierarchy abuse | OWASP LLM01; AI RMF Manage; 800-218A PW.1 | Pattern filter, reviewer boundary, output validation |
| Sensitive data disclosure | LLM02; AI RMF Measure; PW.7 | Canary tokens, bounded outputs, egress allowlist |
| Tool misuse / excessive agency | LLM06; AI RMF Govern; PW.4 | Task tokens, RBAC, deny-and-log, kill switches |
| Agent-to-agent spoofing | LLM08; AI RMF Map; PW.7 | Signed envelopes bound to recipient and task |
| Audit tampering | LLM09; AI RMF Measure; RV.1 | SHA-256 hash chain and verification utility |
| Model or prompt supply-chain drift | LLM03/04; AI RMF Map; PS.2/PW.6 | Pinned model versions and prompt hashes |
| Runaway cost or failure storm | LLM10; AI RMF Manage; PW.8 | Daily caps, rate limits, circuit breakers |

The controls are reference patterns. A deployment must add identity-provider configuration, key management, monitoring, and independent review appropriate to its risk tier.
