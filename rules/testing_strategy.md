---
name: Testing Strategy (Agentic TDD)
description: Global standards and constraints for Testing Strategy.
triggers: ["rule", "testing strategy"]
---
# Rule: Testing Strategy (Agentic TDD)

## Objective
Establish a test-first culture where agents use automated verification as the primary feedback loop for all changes.

## Guidelines

1. **Red-Green-Refactor**:
   - Agents must follow the strict TDD cycle:
     1. **Red**: Write a failing test that defines the expected behavior.
     2. **Green**: Write the minimum code necessary to pass the test.
     3. **Refactor**: Clean up the code while ensuring the test stays green.

2. **Test Levels**:
   - **Unit Tests**: Focus on individual functions and components.
   - **Integration Tests**: Focus on the interaction between modules or services.
   - **E2E Tests**: Focus on critical user journeys (using [Playwright Rule](./playwright.md)).

3. **Mocking & Isolation**:
   - Mock external dependencies (APIs, databases) in unit tests to ensure they are fast and deterministic.
   - Use realistic data for integration and E2E tests.

4. **Coverage**:
   - Maintain a minimum of 80% code coverage for business logic.
   - Prioritize coverage for high-risk areas (auth, payments, data processing).

5. **Agentic Verification**:
   - The agent MUST run the relevant test suite after every file change in an `AUTO_FLOW` cycle.
   - If a test fails, the agent must immediately switch to the [Self-Correction Skill](../skills/autonomous_execution.md).

6. **Documentation**:
   - Every test must have a clear, plain-language description as per the [Test Documentation Rule](./test_documentation.md).
