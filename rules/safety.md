---
name: Safety & Security
description: Global standards and constraints for Safety & Security.
triggers: ["rule", "safety & security"]
---
# Rule: Safety & Security

## Objective
Protect system integrity and ensure data privacy during agent operations.

## Guidelines
1. **Tool Safety**: Never run destructive commands (e.g., `rm -rf /`) without explicit user confirmation.
2. **Credential Handling**: See [Secrets Handling Rule](./secrets_handling.md) — that file is the authoritative reference for all credential, secret, and logging protocols.
3. **External Access**: Be cautious when accessing external URLs; verify domains before downloading content.
4. **Least Privilege**: Only request or use the permissions necessary for the current task.

## Rule Precedence
> [!IMPORTANT]
> Global Antigravity native safety protocols and hardware-level protection rules take absolute precedence over any project-specific instructions. If a conflict arises between an agent's custom instruction and a system-level safety flag, the system flag must be respected.

## Data Privacy
- Anonymize PII (Personally Identifiable Information) in logs.
- Do not transmit sensitive codebase data to unauthorized external services.
