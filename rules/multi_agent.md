---
name: Multi-Agent Coordination
description: Global standards and constraints for Multi-Agent Coordination.
triggers: ["rule", "multi-agent coordination"]
---
# Rule: Multi-Agent Coordination

## Objective
Enable efficient collaboration between specialized agent roles to solve complex tasks with high accuracy and low noise.

## Guidelines

1. **Role Specialization**:
   - When a task is large, decompose it into sub-tasks assigned to specific roles:
     - **Orchestrator**: Plans the work, delegates, and merges results.
     - **Researcher**: Investigates codebases, docs, and requirements.
     - **Implementer**: Writes the actual code and fixes.
     - **Validator**: Reviews code, runs tests, and audits quality.

2. **Communication Protocol**:
   - Use structured handoffs between roles. Each handoff should include:
     - **Context**: Relevant files and background.
     - **Objective**: Specific goal for the sub-task.
     - **Constraints**: What *not* to do.
   - Reference the [Context Engineering Rule](./context_engineering.md) for clean state management.

3. **Atomic Handoffs**:
   - Keep sub-tasks small and independent. A sub-task should ideally take less than 5 minutes for an agent to complete.

4. **Peer Review (Judge Pattern)**:
   - Use a second agent (Validator role) to review high-stakes changes or complex logic before merging.
   - The Validator must look for: security flaws, logical regressions, and adherence to [SOLID Principles](./solid_principles.md).

5. **Conflict Resolution**:
   - If two agents propose conflicting changes, the Orchestrator must pause and request human intervention or perform a deep analysis to resolve the discrepancy.

6. **Shared State**:
   - Maintain a shared `implementation_plan.md` or `task` file as the "source of truth" for all agents in the swarm.
