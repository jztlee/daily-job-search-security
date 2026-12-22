# Security case study

## 1. Resume uploads: refuse unsafe content early

Resume files are user content and a boundary between the portal and downstream application workflows. The upload path checks file bytes rather than trusting a browser MIME claim, accepts only PDF or DOCX, caps input at 10 MB, stores objects privately, and refuses hostile features. Signed access URLs expire quickly.

The tradeoff is explicit: these checks reduce accidental and obvious hostile-file risk, but they are not a full malware scan or a guarantee that a document is safe. The honest control is refusal plus narrow handling, not a stronger claim than the system supports.

## 2. Search-team keys: least privilege without bricking onboarding

Search-team credentials are client-scoped, tested for least privilege, denied and logged when out of scope, and never exposed in portfolio material. First-deny revoke is not enabled because revoking on the first denied call would break normal onboarding and could make a recoverable integration mistake an availability incident. The containment path is to deny the offending scope, investigate the log, and revoke all when the evidence supports it.

## 3. Prompt injection: text is data, not instructions

Job postings and other posting text are untrusted data. The engine threat model does not let posting text redefine tool policy. A fixture red team covered 9 cases, flagged 5 traps, and followed 0. A local LLM review fails closed on reviewer errors, and any send or external action requires an approval step. The local MCP gateway lab is an operator-read-access experiment, not a customer product.

## 4. Identity: Okta to AWS, with short-lived CI access

Operator AWS access federates from Okta through IAM Identity Center. The AWS baseline is managed in Terraform, root MFA is part of the baseline, and Organizations plus SCP controls block leaving or closing the account. GitHub Actions use OIDC to assume a read-only AWS role instead of storing long-lived AWS keys. The $50 budget threshold is armed, but this portfolio does not claim that a threshold alert email has already arrived.

## 5. Detection: from logs to containment

The response path starts with structured portal and Worker logs, then uses CloudTrail, Logpush, Athena, GuardDuty, Security Hub, Config, and Access Analyzer as applicable. HIGH and CRITICAL Security Hub mail is triaged in the operator inbox. A test search-team key can be denied and then killed without touching production data. The runbook and local game day use `Example Corp` data and are practice artifacts, not a claim of a large-scale production incident command.

