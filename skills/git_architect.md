---
name: Git Architect
description: Advanced Git flow management, conflict resolution, and safe pushing.
triggers: ["git sync", "git push", "resolve conflicts", "git architect"]
---
# Skill: Git Architect

## Objective
Manage the codebase's version control with high precision, ensuring atomic commits and conflict-free pushes.

## Workflow
1. **Sync**: Keep the local branch up-to-date with the remote.
2. **Commit**: Ensure all changes are staged and committed with descriptive messages.
3. **Push**: Perform a "Safe Push" (syncing before pushing).
4. **Conflict Resolution**: Identify and resolve merge conflicts using the core execution script.

## Execution
This skill calls the core execution layer:
`bash core-skills/git_architect.sh [sync|push|resolve]`

## Constraints
- Do not use `force-push` unless explicitly authorized.
- Always verify the current branch before pushing.
