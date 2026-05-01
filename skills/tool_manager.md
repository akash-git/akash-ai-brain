---
name: Tool Manager
description: Automates the installation, registration, and documentation of new MCP tools.
triggers: ["install tool", "add mcp server", "register tool"]
---
# Skill: Tool Manager

## Objective
Seamlessly integrate new MCP tools into the agent's environment and the brain's knowledge base.

## Workflow

1. **Discovery**:
   - Use `scripts/sync_mcp_registry.py` to find available tools.
   - Search the cached `cache/mcp_registry.json` for keywords.

2. **Installation**:
   - Update `tools/mcp_config.json` with the new server details (command, args, env).
   - Verify the connection by listing tools from the new server.

3. **Documentation**:
   - Create a corresponding `SKILL.md` in `skills/` if the tool provides a significant new capability.
   - Update `agents.md` if the tool should be part of the global registry.

4. **Verification**:
   - Run `scripts/lint_brain.py` to ensure the new documentation meets standards.
