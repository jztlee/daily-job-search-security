from __future__ import annotations

import hashlib


def verify_pinned_model(model_version: str, allowed_versions: set[str]) -> None:
    if model_version not in allowed_versions:
        raise ValueError("model version is not pinned in the approved set")


def prompt_integrity(prompt: str) -> str:
    return hashlib.sha256(prompt.encode()).hexdigest()


def verify_prompt_integrity(prompt: str, expected_hash: str) -> None:
    if prompt_integrity(prompt) != expected_hash:
        raise ValueError("prompt integrity hash mismatch")
