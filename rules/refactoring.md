---
name: Refactoring & Technical Debt
description: Global standards and constraints for Refactoring & Technical Debt.
triggers: ["rule", "refactoring & technical debt"]
---
# Rule: Refactoring & Technical Debt

## Objective
Proactively manage code quality and technical debt to ensure the long-term maintainability and agility of the codebase.

## Guidelines

1. **Leave it Better**:
   - Follow the "Boy Scout Rule": always leave the code slightly cleaner than you found it.
   - Perform small refactors (renaming, extracting functions, simplifying logic) alongside feature work.

2. **Identify Tech Debt**:
   - Explicitly tag technical debt in the codebase using `// TODO:`, `// FIXME:`, or `// DEPRECATED:`.
   - Record significant debt items in the `task` management system.

3. **Prioritize Quality**:
   - Do not sacrifice long-term maintainability for short-term speed unless explicitly authorized by the user for a prototype.
   - If a "quick fix" is applied, create a follow-up task to implement the proper solution.

4. **DRY (Don't Repeat Yourself)**:
   - Identify and consolidate duplicate logic into reusable components or utilities.
   - Ensure that any shared logic is well-tested and documented.

5. **Decoupling**:
   - Use dependency injection and interfaces to minimize coupling between modules.
   - Avoid "God Objects" or monolithic files that handle too many responsibilities.

6. **Documentation Debt**:
   - Ensure that refactored code is accompanied by updated comments and external documentation as per the [Task Management Rule](./task_management.md).
