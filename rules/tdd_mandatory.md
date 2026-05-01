---
name: Mandatory TDD & Unit Testing
description: Global standards and constraints for Mandatory TDD & Unit Testing.
triggers: ["rule", "mandatory tdd & unit testing"]
---
# Rule: Mandatory TDD & Unit Testing

## Objective
Ensure code quality and regression safety by requiring tests for every logic change.

## Guidelines
1. **TDD First**: Follow the **Red-Green-Refactor** cycle as defined in the [Testing Strategy Rule](./testing_strategy.md) — that file is the single source of truth for the RGR process.
2. **Mandatory Coverage**: No production logic change should be submitted without accompanying unit tests.
3. **Isolation**: Unit tests must be fast and isolated. Mock external dependencies (DBs, APIs, File System).
4. **Behavior Focused**: Tests should describe "what" the code does, not "how" it's implemented (avoid testing private methods).
5. **Regression Testing**: When fixing a bug, first write a test that reproduces the bug, then fix it.

## Exception Policy
- Trivial changes (comments, documentation, CSS tweaks) do not require unit tests.
- UI-only changes may be covered by E2E tests instead of unit tests if unit testing is impractical.
