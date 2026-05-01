---
name: Autonomous Execution
description: Multi-step task automation with self-correction loops and command manifests.
triggers: ["execute", "automate", "loop", "autoflow", "verification"]
---
# Skill: Autonomous Execution

## Objective
Execute complex, multi-step development tasks by looping through implementation and verification phases until the goal is achieved.

## Workflow
1. **Goal Initialization**: Parse the target task and identify success criteria.
2. **Command Manifest**: Create a `.autoflow` file in the project root. List all required commands (e.g., build, test, deploy) with one command per line. If a command needs `sudo`, include it in the line. Seek initial user approval for this file.
3. **Implementation Phase**: Apply the initial change set to the codebase.
4. **Verification Phase**:
   - Execute commands from the manifest.
   - Execute relevant tests (`npm test`, `pytest`, etc.).
   - Start and inspect the application environment if necessary (e.g., using `browser` or `read_url_content`).
5. **Self-Correction Loop**:
   - If tests fail, analyze error messages and logs immediately.
   - Formulate a fix and apply it.
   - Return to the Verification Phase.
6. **Finalization**: Once all tests pass, perform a final audit of the changes against the project's coding standards and documentation rules.
7. **Git Commit**: Commit the verified changes using the task name followed by 'v' (e.g., `git commit -m "task-name v"`).

## Autonomous Capabilities
- **Background Processes**: Use persistent terminals to keep dev servers or watchers running while making changes.
- **Log Analysis**: Automatically grep and parse large log files to find the root cause of failures.
- **Environment Cleanup**: Ensure all background processes are safely terminated after the task is finished.

## Constraints
- The [Continuous Flow Rule](../rules/continuous_flow.md) governs safety and iteration limits. Key limits, repeated here for visibility:
  - **Max Iterations**: Default maximum of **5 autonomous iterations** per task. Request user permission to continue beyond this.
  - **Stagnation**: If the error is unchanged for **2 consecutive iterations**, stop and request user intervention.
  - **Resource**: Stop if the environment becomes unresponsive (high CPU/memory).
- Update the `task` file status after each successful loop iteration.
