---
name: Task Management & Tracking
description: Global standards and constraints for Task Management & Tracking.
triggers: ["rule", "task management & tracking"]
---
# Rule: Task Management & Tracking

## Objective
Maintain a transparent and up-to-date record of all planned, in-progress, and completed work.

## Guidelines
1. **Always Track**: Every discussion that results in a planned action must be recorded as a task.
2. **Project Scope**: Tasks must be saved within a `tasks/` directory at the project root. Each task should be an independent Markdown file (e.g., `tasks/feature_name_TASK-001.md`).
3. **Continuous Updates**:
   - **New Task**: Create a new file for each independent unit of work.
   - **In Progress**: Update the specific task file status to `[/]`.
   - **Completed**: Update the status to `[x]` after verification.
4. **Change Context**: When a code change is made, the corresponding task must be updated with a brief note or link to the change.
5. **Consistency**: Use the standard Markdown checkbox format for easy parsing by agents and humans.

## Task File Structure
- **Title**: Clear name of the task.
- **Status**: Current state (`[ ]`, `[/]`, `[x]`).
- **Description**: Detailed objective.
- **Sub-tasks**: Nested list of atomic steps.
- **Change Context**: Link to the code changes or PR.
