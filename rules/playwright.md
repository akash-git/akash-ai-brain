---
name: Playwright Automation
description: Global standards and constraints for Playwright Automation.
triggers: ["rule", "playwright automation"]
---
# Rule: Playwright Automation

## Objective
Maintain a robust, high-performance, and non-flaky end-to-end testing suite using Playwright.

## Guidelines

1. **Locator Strategy**:
   - Prioritize user-facing locators in this order:
     1. `page.getByRole()`
     2. `page.getByLabel()`
     3. `page.getByPlaceholder()`
     4. `page.getByText()`
     5. `page.getByTestId()` (Use `data-testid` in source code).
   - **Avoid** CSS and XPath selectors unless absolutely necessary for complex relationships.

2. **Page Object Model (POM)**:
   - Use POM classes to encapsulate page-specific logic and locators.
   - POMs should be located in a dedicated `pages/` directory.

3. **Fixtures**:
   - Use Playwright fixtures (`test`, `expect`) to handle setup, teardown, and context sharing.
   - Avoid global state between tests.

4. **Assertions**:
   - Use web-first assertions (e.g., `await expect(page.getByRole('button')).toBeVisible()`). These assertions automatically wait for the condition to be met.

5. **Configuration**:
   - Manage environment-specific configurations (URLs, credentials, timeouts) in `playwright.config.ts`.
   - Ensure the `testIdAttribute` is set to `data-testid` in the config.

6. **Android Automation**:
   - When testing Android apps via Playwright (WebView components), ensure the device is properly initialized and the correct context is selected.
   - Reference the [Android Automation Skill](../skills/test_execution.md) for coordinate-based fallback if needed.

7. **Verification**:
   - Always run tests with the `--headed` flag during local development/debugging and `--headless` in CI.
   - Capture trace files, screenshots, and videos for failed tests as per the [Observability Rule](./observability.md).
