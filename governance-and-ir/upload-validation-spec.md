# Safe upload and resume validation specification

- Accept only an explicit allowlist of MIME types and extensions; do not trust the client-provided MIME header.
- Enforce byte-size, page-count, and decompression-ratio limits before parsing.
- Store uploads outside executable paths with generated opaque object keys.
- Scan with malware detection and quarantine on timeout or inconclusive result.
- Strip active content and macros from office documents where supported.
- Reject path traversal, polyglot files, embedded scripts, and password-protected archives unless reviewed.
- Serve downloads with `Content-Disposition: attachment`, `X-Content-Type-Options: nosniff`, and short-lived authorization.
- Log decision metadata only; never log resume text, personal data, tokens, or raw document contents.
