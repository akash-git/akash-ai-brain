---
name: Git Workflow
description: Global standards and constraints for Git Workflow.
triggers: ["rule", "git workflow"]
---
# Rule: Git Workflow

## Objective
Maintain a clean, auditable, and safe Git history for all agent-driven and human-driven code changes.

## Guidelines

1. **Feature Branches**:
   - Never commit directly to `main`, `master`, or any release branch.
   - All agent-initiated work must happen on a dedicated feature branch named after the task (e.g., `feat/task-name` or `fix/issue-slug`).

2. **Atomic Commits**:
   - Each commit must represent one logical, reviewable unit of change.
   - Avoid large, monolithic commits that bundle unrelated changes.

3. **Commit Message Format**:
   - For general commits: Use Conventional Commits format — `<type>(<scope>): <description>` (e.g., `feat(auth): add JWT refresh logic`).
   - For `AUTO_FLOW` cycle commits: Use `<task_name> v` format as defined in the [Continuous Flow Rule](./continuous_flow.md).

4. **Read Before Modifying**:
   - Before editing a file, always read its current contents to understand the existing state and avoid overwriting manual changes.

5. **Do Not Touch**:
   - Agents must not modify lock files (`package-lock.json`, `yarn.lock`, `poetry.lock`) unless the task is specifically a dependency update.
   - Agents must not modify CI/CD pipeline files (`.github/workflows/`, `Jenkinsfile`, etc.) without explicit user instruction.

6. **Post-Change Linting**:
   - After making code changes, run the project's linter (if configured) before committing.

7. **No Force Push**:
   - Never use `git push --force` on shared or remote branches. Use `--force-with-lease` only if absolutely necessary and the user has given explicit approval.
