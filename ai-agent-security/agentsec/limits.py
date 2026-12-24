from __future__ import annotations

from dataclasses import dataclass, field


@dataclass
class EngineGuard:
    daily_cap_units: int = 1000
    rate_limit: int = 5
    failures_before_pause: int = 3
    used_units: int = 0
    calls: int = 0
    consecutive_failures: int = 0
    paused: bool = False
    _window: list[int] = field(default_factory=list)

    def allow(self, units: int, now: int) -> bool:
        self._window = [stamp for stamp in self._window if stamp > now - 60]
        if self.paused or units < 0 or self.used_units + units > self.daily_cap_units or len(self._window) >= self.rate_limit:
            return False
        self._window.append(now)
        self.used_units += units
        self.calls += 1
        return True

    def record_result(self, success: bool) -> None:
        self.consecutive_failures = 0 if success else self.consecutive_failures + 1
        if self.consecutive_failures >= self.failures_before_pause:
            self.paused = True
