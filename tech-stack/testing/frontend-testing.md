---
name: Frontend Testing Strategy
description: Guidelines for testing React/Vue applications using Jest, RTL, and Playwright.
triggers: ["frontend testing", "jest", "react testing library", "playwright", "e2e"]
---
# Rule: Frontend Testing Strategy

## Objective
Standardize unit, integration, and End-to-End (E2E) testing for frontend applications.

## 1. Unit & Component Testing
- Use **Vitest** or **Jest** as the test runner.
- Use **Testing Library** (React Testing Library / Vue Testing Library) for component tests.
- **Rule of Thumb**: Test components based on user behavior and accessibility roles, not internal implementation details or state variables.
- Example: `screen.getByRole('button', { name: /submit/i })` instead of finding a button by a CSS class.

## 2. Mocking
- Mock network requests using **MSW (Mock Service Worker)** at the network level rather than mocking `fetch` or `axios` directly.

## 3. End-to-End (E2E) Testing
- Use **Playwright** for E2E testing.
- Target critical user journeys (e.g., Login, Checkout, Account Creation).
- Do not use E2E tests for exhaustive edge-case testing; rely on unit tests for those to maintain a fast pipeline.
