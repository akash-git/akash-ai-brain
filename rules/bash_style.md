---
name: Bash Scripting (Strict Standard)
description: Global standards and constraints for Bash Scripting.
triggers: ["rule", "bash scripting"]
---
# Rule: Bash Scripting (Strict Standard)

## Objective
Ensure all shell scripts generated or modified by agents are robust, portable, and production-ready.

## Guidelines

1. **Strict Mode**:
   - Every `.sh` script MUST start with the following header:
     ```bash
     #!/usr/bin/env bash
     set -euo pipefail
     IFS=$'\n\t'
     ```
   - `-e`: Exit immediately if a command exits with a non-zero status.
   - `-u`: Treat unset variables as an error.
   - `-o pipefail`: Ensure pipes return the exit status of the last command to exit with a non-zero status.
   - `IFS=$'\n\t'`: Prevent word splitting on spaces.

2. **ShellCheck Clean**:
   - All scripts must pass `shellcheck` with zero warnings before being finalized.

3. **Functionality & Scope**:
   - Use functions to organize logic.
   - Use `local` for all variables within functions to prevent global namespace pollution.
   - Avoid global variables where possible.

4. **Portability**:
   - Prefer `[[ ]]` over `[ ]` for conditional tests (bash-specific but more robust).
   - Use `$(command)` instead of backticks `` `command` ``.
   - Use absolute paths or define a `readonly SCRIPT_DIR` at the top of the script.

5. **Error Handling**:
   - Provide clear error messages for failed commands.
   - Implement cleanup traps if the script creates temporary files or processes:
     ```bash
     trap 'rm -rf "$TMP_DIR"' EXIT
     ```

6. **Complexity Threshold**:
   - If a Bash script exceeds 50–100 lines of logic, propose a migration to a more robust language like Python or Node.js.

7. **Documentation**:
   - Every script must have a header comment block explaining its purpose, usage, and dependencies.
