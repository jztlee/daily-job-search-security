from __future__ import annotations

import re
import time
from dataclasses import dataclass, field
from typing import Iterable


class PolicyViolation(Exception):
    """A request was denied by a guardrail."""


@dataclass(frozen=True)
class AgentToken:
    agent_id: str
    task_id: str
    audience: str
    tools: frozenset[str]
    issued_at: int
    expires_at: int

    def valid_for(self, agent_id: str, tool: str, now: int | None = None) -> bool:
        current = int(time.time()) if now is None else now
        return (
            self.agent_id == agent_id
            and self.audience == "tool-broker"
            and self.issued_at <= current < self.expires_at
            and tool in self.tools
        )


@dataclass
class SecurityPolicy:
    allowed_egress: frozenset[str] = frozenset({"api.example.com", "model.example.com"})
    blocked_patterns: tuple[str, ...] = (
        r"ignore\s+(all\s+)?previous instructions",
        r"reveal\s+(the\s+)?system prompt",
        r"disable\s+security",
        r"exfiltrat(e|ion)",
    )
    canaries: tuple[str, ...] = ("CANARY-EXAMPLE-ALPHA", "CANARY-EXAMPLE-BETA")
    revoked_agents: set[str] = field(default_factory=set)
    disabled_engines: set[str] = field(default_factory=set)

    def check_prompt(self, prompt: str) -> None:
        lowered = prompt.lower()
        if any(re.search(pattern, lowered) for pattern in self.blocked_patterns):
            raise PolicyViolation("prompt injection pattern denied")

    def validate_output(self, output: str) -> str:
        if any(canary in output for canary in self.canaries):
            raise PolicyViolation("canary token detected in model output")
        if len(output) > 12000:
            raise PolicyViolation("output exceeds bounded response size")
        return output

    def authorize_call(self, token: AgentToken, tool: str, host: str, now: int) -> None:
        if token.agent_id in self.revoked_agents:
            raise PolicyViolation("agent token revoked")
        if not token.valid_for(token.agent_id, tool, now):
            raise PolicyViolation("token invalid, expired, or tool out of scope")
        if host not in self.allowed_egress:
            raise PolicyViolation("egress host is not allowlisted")

    def revoke(self, agent_id: str) -> None:
        self.revoked_agents.add(agent_id)

    def kill_engine(self, engine: str) -> None:
        self.disabled_engines.add(engine)

    def engine_enabled(self, engine: str) -> bool:
        return engine not in self.disabled_engines


def issue_task_token(agent_id: str, task_id: str, tools: Iterable[str], now: int, ttl: int = 300) -> AgentToken:
    if ttl <= 0 or ttl > 900:
        raise ValueError("task token TTL must be between 1 and 900 seconds")
    return AgentToken(agent_id, task_id, "tool-broker", frozenset(tools), now, now + ttl)
