---
name: Python Tech-Stack
description: Standards for Function Reflection, Pytest, and modern async patterns.
triggers: ["python", "pytest", "fastapi"]
---
# Rule: Python Standards

## 1. Function Reflection
- **Self-Correction**: Before fixing a bug, the agent MUST explicitly reflect on why the previous implementation failed (the "reflection" pattern from `pontus-aberg`).
- **Traceability**: Use logging extensively to trace function entry/exit and variable states.

## 2. Testing (`pytest`)
- **Adversarial Testing**: Create test cases that specifically target boundary conditions and invalid inputs.
- **Mocking**: Use `unittest.mock` or `pytest-mock` to isolate dependencies.

## 3. Async Patterns
- Prefer `asyncio` for I/O-bound tasks.
- Avoid mixing `sync` and `async` code without proper bridging (e.g., `run_in_executor`).
