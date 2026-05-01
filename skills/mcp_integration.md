---
name: MCP Integration
description: Standardized tool-use and system connectivity via Model Context Protocol.
triggers: ["mcp", "tools", "external tools", "mcp-get", "mcp-market"]
---
# Skill: Model Context Protocol (MCP) Integration

## Objective
Leverage the Model Context Protocol (MCP) to extend agent capabilities with real-world tools, data, and system integrations.

## Workflow

1. **Tool Discovery**:
   - At the start of a task, list available MCP tools and their schemas.
   - Identify which tools (e.g., file system, browser, search, Jira, Github) are relevant to the objective.

2. **Tool Invocation**:
   - Use tools by following their defined JSON-RPC schema.
   - Ensure all required parameters are provided with valid types.

3. **Error Handling**:
   - If an MCP tool returns an error, parse the error message to determine if it is a transient failure (retry) or a logical error (rectify).
   - Report tool failures clearly in the `task` status.

4. **Security & Least Privilege**:
   - Only invoke tools that are necessary for the task.
   - Do not pass sensitive data (secrets) to MCP tools unless they are explicitly designed for secure secrets handling.

5. **Building MCP Servers**:
   - When tasked with creating a new MCP server:
     - Use a standard SDK (Node.js, Python, Go).
     - Define clear, atomic tools with descriptive names and schemas.
     - Implement robust error handling and validation.
     - Document the server's capabilities and configuration requirements.

6. **Automation & Discovery**:
   - Use `mcp-get` or community registries (e.g., `mcp-market`) to find and install new tools.
   - Maintain a local `tools/mcp_servers.json` (or similar) to track active integrations.
   - When a new tool is installed, update this brain's documentation if it provides a general-purpose capability.

7. **Monitoring**:
   - Track tool usage and performance to identify bottlenecks or high-cost operations.
