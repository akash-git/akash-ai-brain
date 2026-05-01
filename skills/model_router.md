---
name: Model Router
description: Automates task delegation to usage-based model tiers (Expert, Advanced, Basic). Can be bypassed or forced to cloud.
triggers: ["route task", "delegate plan", "switch model", "skip router"]
skip: true
---
# Skill: Model Router

## Objective
Enable the orchestrator to programmatically dispatch tasks to the most efficient model tier, optimizing for cost, latency, and cloud quota.

## Workflow
1. **Parse**: Scan the implementation plan or task list for usage tags (e.g., `[Expert]`, `[Advanced]`, `[Basic]`).
2. **Assign**: Match tags to configured models in `config/router.json`.
3. **Execute**: Submit the task context to the designated model (or fallback if quota is exceeded).
4. **Collect**: Aggregate results and update the task status.

## Execution
`python3 core-skills/model_router.py --plan {path_to_plan} [--quota-limit 80] [--skip-router] [--skip-local]`

## Configurability
- **Skip Router**: Set `skip_router: true` in `config/router.json` or use `--skip-router` flag to bypass all routing logic. The agent will then default to the cloud model of the requested tier.
- **Skip Local**: Set `skip_local: true` in `config/router.json` or use `--skip-local` flag to prevent falling back to local models (e.g., when high precision is required).
- **Environment Variables**: `ANTIGRAVITY_SKIP_ROUTER=true` and `ANTIGRAVITY_SKIP_LOCAL=true` can also be used for global overrides.

## Configuration
Endpoints are defined in `config/router.json`.
