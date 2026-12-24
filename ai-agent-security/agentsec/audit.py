from __future__ import annotations

import hashlib
import json
from dataclasses import dataclass


@dataclass(frozen=True)
class AuditEvent:
    sequence: int
    action: str
    actor: str
    outcome: str
    details: dict[str, str]
    previous_hash: str
    event_hash: str


class AuditChain:
    def __init__(self) -> None:
        self.events: list[AuditEvent] = []

    def append(self, action: str, actor: str, outcome: str, details: dict[str, str] | None = None) -> AuditEvent:
        previous = self.events[-1].event_hash if self.events else "0" * 64
        sequence = len(self.events)
        payload = {"sequence": sequence, "action": action, "actor": actor, "outcome": outcome,
                   "details": details or {}, "previous_hash": previous}
        digest = hashlib.sha256(json.dumps(payload, sort_keys=True, separators=(",", ":")).encode()).hexdigest()
        event = AuditEvent(sequence, action, actor, outcome, payload["details"], previous, digest)
        self.events.append(event)
        return event

    def verify(self) -> bool:
        previous = "0" * 64
        for expected_sequence, event in enumerate(self.events):
            if event.sequence != expected_sequence or event.previous_hash != previous:
                return False
            payload = {"sequence": event.sequence, "action": event.action, "actor": event.actor,
                       "outcome": event.outcome, "details": event.details, "previous_hash": event.previous_hash}
            expected = hashlib.sha256(json.dumps(payload, sort_keys=True, separators=(",", ":")).encode()).hexdigest()
            if expected != event.event_hash:
                return False
            previous = event.event_hash
        return True
