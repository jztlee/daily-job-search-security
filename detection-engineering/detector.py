"""AWS Lambda detector for sanitized CloudTrail and Workers Logpush events."""
from __future__ import annotations
import os
from collections import Counter
from typing import Any

RULES = {
    "auth_failure": lambda e: e.get("eventName") in {"ConsoleLogin", "AssumeRoleWithWebIdentity"} and e.get("success") is False,
    "key_guessing": lambda e: e.get("eventName") == "GetCallerIdentity" and e.get("errorCode") == "AccessDenied",
    "refused_operator_call": lambda e: e.get("eventName") == "OperatorCall" and e.get("outcome") == "denied",
    "portal_error": lambda e: e.get("source") == "workers" and int(e.get("status", 0)) >= 500,
    "failed_scheduled_job": lambda e: e.get("eventName") == "ScheduledJob" and e.get("status") == "failed",
}

def detect(events: list[dict[str, Any]]) -> list[dict[str, Any]]:
    findings = []
    for event in events:
        for rule, predicate in RULES.items():
            if predicate(event):
                findings.append({"rule": rule, "event_id": event.get("eventId", "redacted-event"), "severity": "medium"})
    return findings

def lambda_handler(event: dict[str, Any], _context: Any) -> dict[str, Any]:
    events = [record.get("detail", record) for record in event.get("Records", [])]
    findings = detect(events)
    return {"finding_count": len(findings), "findings": findings,
            "mode": "DRY_RUN" if os.getenv("DRY_RUN", "true").lower() == "true" else "ALERT"}

def summarize(findings: list[dict[str, Any]]) -> dict[str, int]:
    return dict(Counter(f["rule"] for f in findings))
