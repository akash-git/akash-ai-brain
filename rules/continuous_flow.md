---
name: Autonomous Continuous Flow
description: Global standards and constraints for Autonomous Continuous Flow.
triggers: ["rule", "autonomous continuous flow"]
---
# Rule: Autonomous Continuous Flow

## Identifier: `AUTO_FLOW`
When this identifier is used, the agent enters an autonomous mode governed by this rule.

## Objective
Enable agents to autonomously execute the development cycle—Change, Deploy, Test, and Fix—to reach a target state with minimal manual intervention.

## Guidelines

1. **Cycle Definition**: The agent must follow a strict loop:
   - **Change**: Modify code based on the task requirements.
   - **Deploy/Verify**: Start necessary services and run automated tests or verification scripts.
   - **Analyze**: Parse logs and outputs to identify regressions or failures.
   - **Rectify**: Apply fixes to resolve identified issues.
   - **Loop**: Repeat until all verification steps pass or a "Definition of Done" is met.

2. **Command Manifest (`.autoflow`)**:
   - The agent is authorized to create a `.autoflow` file in the project root.
   - **Format**: The file must contain one specific command per line. Any command allowed in the project scope can be included.
   - **Sudo**: If a command requires root privileges, `sudo` must be prefixed to the command on its respective line within the `.autoflow` file.
   - Once the `.autoflow` file is created and the user provides initial approval, the agent may execute any command listed in the file multiple times without further explicit permission for each run.

3. **Command Autonomy**:
   - Within the project scope, the agent is authorized to use `run_command` and `send_command_input` to manage the build/test cycle.
   - **SafeToAutoRun**: Use `SafeToAutoRun: true` for commands listed in the manifest or those that do not persist changes outside the project directory.

4. **Environment Management**:
   - The agent should handle environment setup (e.g., starting a dev server in a background persistent terminal) and cleanup (e.g., terminating processes after verification).
   - Use `command_status` to monitor long-running processes (dev servers, watchers).

5. **Progress Logging**:
   - Update the active `task` file or `implementation_plan.md` after each iteration to reflect current progress and failures.
   - Provide a concise summary to the user if the loop exceeds 3 iterations without success.

6. **Circuit Breakers**:
   - **Max Iterations**: Default to a maximum of 5 autonomous iterations per task. Request user permission to continue beyond this.
   - **Stagnation**: If the error remains unchanged for 2 consecutive iterations, stop and request user intervention for debugging.
   - **Resource Usage**: Monitor CPU and memory if possible; stop if the environment becomes unresponsive.

7. **Git Commitment**:
   - Once a task is successfully verified, the agent must commit the changes to Git.
   - **Commit Message**: Use the format `<task_name> v` to ensure a consistent and trackable history.

## Verification
- A flow is considered complete ONLY when:
  1. All tests pass.
  2. The user-defined objective is satisfied.
  3. The changes are committed to the repository with the correct message format.
- Final validation must be reported clearly to the user with evidence (logs, screenshots, or test reports).
