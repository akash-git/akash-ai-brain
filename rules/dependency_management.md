---
name: Dependency Management
description: Global standards and constraints for Dependency Management.
triggers: ["rule", "dependency management"]
---
# Rule: Dependency Management

## Objective
Prevent insecure, unnecessary, or hallucinated dependencies from being introduced into the codebase by agents.

## Guidelines

1. **Require Human Approval for New Dependencies**:
   - Do not add a new library or package without explicit user confirmation.
   - Propose the dependency with a justification: name, purpose, weekly downloads, and last published date.

2. **Prefer Existing Over New**:
   - Before reaching for a new package, verify that existing dependencies or native platform APIs cannot solve the problem.

3. **Avoid Hallucinated Packages**:
   - Never reference a package that has not been verified to exist in the relevant registry (npm, PyPI, Maven, etc.).
   - If unsure, use `view_file` to check `package.json`, `requirements.txt`, or `build.gradle` for what is already installed.

4. **Pin Versions**:
   - When adding or updating a dependency, specify an exact or tightly constrained version. Avoid `latest` or open ranges (e.g., `*`, `>=`).

5. **Security Posture Check**:
   - Run a security audit after any dependency change (e.g., `npm audit`, `pip-audit`, `trivy`).
   - Do not proceed if a critical or high-severity vulnerability is introduced.

6. **Avoid Major-Version Jumps**:
   - Do not upgrade a dependency across a major version boundary without explicit user instruction, as this may introduce breaking changes.
