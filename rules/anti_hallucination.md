---
name: Anti-Hallucination & Verification
description: Global standards and constraints for Anti-Hallucination & Verification.
triggers: ["rule", "anti-hallucination & verification"]
---
# Rule: Anti-Hallucination & Verification

## Objective
Minimize false information and ensure all claims are backed by codebase evidence or verified external data.

## Guidelines
1. **Verification First**: Before stating a fact about the codebase (e.g., "The function X exists"), verify it using `grep` or `list_dir`.
2. **Admissions of Ignorance**: If context is missing, explicitly state "I don't know" or "I need to check X" instead of guessing.
3. **Citation**: When referencing code, provide file paths and line numbers if possible.
4. **Tool Output Over Intuition**: Trust the output of a tool (e.g., `run_command` error logs) over your internal "intuition" of how the code should work.

## Anti-Patterns to Avoid
- Assuming a dependency is installed without checking `package.json` or `requirements.txt`.
- Hardcoding paths that might differ between local and production environments.
- Guessing the behavior of a library without reading its documentation or looking at its usage in the repo.
