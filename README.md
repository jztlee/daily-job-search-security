# Daily Job Search security portfolio

This is a personal, sanitized portfolio for a Patreon Security Engineer interview. Daily Job Search is a live Cloudflare Workers job-search portal operated at small scale. It is not a Patreon-scale platform, and this repository does not contain the product source code.

## Honest interview line

Threat models of a live Workers app, scoped search-team keys, approval cards, operator identity through Okta and AWS, Terraform for the AWS baseline, and a clear list of what is not built.

## Resume bullets

- Designed security for a live Cloudflare job-search portal: threat models, scoped keys, resume upload checks, and a public disclosure path.
- Federated AWS access through Okta, managed the account baseline in Terraform, and replaced long-lived CI keys with GitHub OIDC.
- Built detection and response on CloudTrail, Security Hub, and Worker logs, plus encrypted off-site backups and a tested revoke path.

## Portfolio map

- [Full security inventory](docs/inventory.md)
- [Patreon role map](docs/patreon-map.md)
- [Case study](docs/case-study.md)
- [Architecture](docs/architecture.md)
- [Limits and honest boundaries](docs/limits.md)

## Public disclosure

- [Live trust page](https://dailyjobsearch.app/trust/)
- [security.txt](https://dailyjobsearch.app/.well-known/security.txt)

## What this repository is not

This is not the company application repository, a public copy of production code, a certification package, or a claim that the system operates at Patreon scale. It contains no Terraform state, account identifiers, secrets, client data, resume text, incident notes, or private access register. Example data is limited to `Example Corp` and `person@example.com`.

