---
name: Memory Sync
description: Cross-machine agent memory syncing and session recovery.
triggers: ["sync brain", "save learning", "restore session", "timeline"]
---
# Skill: Memory Sync

## Objective
Ensure that agent learnings, timelines, and session states are persisted and synchronized across development environments.

## Workflow
1. **Learn**: Record a key technical learning or project decision. This is isolated to the project workspace by default.
2. **Time**: Update the task timeline and status.
3. **Sync**: 
   - For `Akash-brain` (global): Push to the central repo.
   - For other projects: Synchronize memory to a Knowledge Item (KI) using `bash scripts/sync_project_ki.sh`.

## Execution
`bash core-skills/memory_sync.sh {learn|time|sync} [args]`

## Isolation & Storage
- **Global Memory**: `/apps/Akash-brain/logs`
- **Project Memory**: Centralized root defined in `config/memory.json` (Default: `~/.gemini/antigravity/project-memories/`).
- Projects are isolated based on their absolute path and repository name.

## Constraints
- Do not sync sensitive data (secrets) via the learning logs.
- Use atomic entries for easier merging.
