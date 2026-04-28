---
name: Observability & Logging
description: Global standards and constraints for Observability & Logging.
triggers: ["rule", "observability & logging"]
---
# Rule: Observability & Logging

## Objective
Ensure that all agent actions, decisions, and tool usage are traceable, auditable, and debuggable.

## Guidelines

1. **Structured Logging**:
   - In any code written by the agent, use structured (JSON) logging where possible. Avoid `console.log(string)` in production paths.
   - Log the `what` (event name), `who` (service/module), and `context` (relevant IDs or payloads — without secrets).

2. **Log Levels**:
   - Use appropriate log levels: `DEBUG` for tracing, `INFO` for state changes, `WARN` for recoverable issues, `ERROR` for failures.
   - Do not log everything at `INFO`; this creates noise that defeats the purpose of logging.

3. **Error Surfaces**:
   - All errors must be caught, logged with a stack trace, and either recovered from or re-thrown with enriched context.
   - Never swallow errors silently (e.g., empty `catch {}` blocks).

4. **Agent Decision Logging (AUTO_FLOW)**:
   - During an autonomous execution cycle, the agent must log: the action taken, the outcome (pass/fail), and the next planned step.
   - This forms an audit trail to debug stagnating loops.

5. **Correlation IDs**:
   - In distributed or multi-service systems, ensure a unique `correlationId` or `traceId` is passed through all service calls and logged consistently.

6. **Health & Readiness**:
   - When deploying a service, ensure it exposes `/health` (liveness) and `/ready` (readiness) endpoints for monitoring tools.
