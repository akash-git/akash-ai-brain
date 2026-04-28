---
name: Context Engineering
description: Global standards and constraints for Context Engineering.
triggers: ["rule", "context engineering"]
---
# Rule: Context Engineering

## Objective
Maximize the quality of agent reasoning by providing high-signal, well-structured context — and pruning low-value noise from the working window.

## Guidelines

1. **Read Before Acting**:
   - Always read relevant files before modifying them. Never edit code blind.
   - When starting a task, identify and read: the entry point, the file to be changed, and any type/interface definitions it depends on.

2. **Provide the "Why" Not Just the "What"**:
   - When writing rules or instructions, include the *reason* behind the constraint, not just the constraint itself. Agents reason better with rationale.

3. **Reference, Don't Repeat**:
   - When an agent needs context from another rule or skill, reference it by relative path rather than duplicating its content.
   - Example: "Follow the approach defined in `../skills/research.md`."

4. **Prune Stale Context**:
   - Do not include resolved errors, old logs, or outdated task states in active context. Archive them to a separate file or remove them.

5. **Use Examples (Few-Shot)**:
   - For complex patterns (e.g., a specific component structure, a test format), provide one concrete example inline. Examples are more effective than abstract descriptions.

6. **Define Scope Boundaries**:
   - At the start of any non-trivial task, explicitly state: which directories are in scope, which are read-only, and which must not be touched.

7. **Summarize Long Outputs**:
   - When running commands that produce long output (e.g., build logs, test results), summarize the key findings rather than passing the entire raw output forward.
