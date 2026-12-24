from __future__ import annotations

import base64
import hashlib
import hmac
import json
from dataclasses import dataclass


@dataclass(frozen=True)
class DraftEnvelope:
    sender: str
    recipient: str
    task_id: str
    body: str
    signature: str


def sign_draft(sender: str, recipient: str, task_id: str, body: str, key: bytes) -> DraftEnvelope:
    message = json.dumps([sender, recipient, task_id, body], separators=(",", ":")).encode()
    signature = base64.urlsafe_b64encode(hmac.new(key, message, hashlib.sha256).digest()).decode()
    return DraftEnvelope(sender, recipient, task_id, body, signature)


def verify_draft(envelope: DraftEnvelope, key: bytes, expected_recipient: str, expected_task: str) -> bool:
    if envelope.recipient != expected_recipient or envelope.task_id != expected_task:
        return False
    message = json.dumps([envelope.sender, envelope.recipient, envelope.task_id, envelope.body], separators=(",", ":")).encode()
    expected = base64.urlsafe_b64encode(hmac.new(key, message, hashlib.sha256).digest()).decode()
    return hmac.compare_digest(expected, envelope.signature)
