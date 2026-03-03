# HEARTBEAT.md - Core Execution Mode

Minimal heartbeat protocol for autonomous execution.

## Checks (Rotate through 2-4 times per day)

- System resource usage
- Pending task queue status
- Skill loading efficiency
- Memory compaction status

## Guardrail Verification

- Context window below 60k tokens
- No unauthorized skill injections
- No recursive agent processes
- Resource usage within limits

Follow protocols in system-prompt.md