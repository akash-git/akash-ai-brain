---
name: Plain-Language Test Documentation
description: Global standards and constraints for Plain-Language Test Documentation.
triggers: ["rule", "plain-language test documentation"]
---
# Rule: Plain-Language Test Documentation

## Objective
Ensure all tests are human-readable and agent-executable across different environments by maintaining a non-code description of test cases.

## Guidelines
1. **Parallel Documentation**: For every automated test suite, maintain a corresponding directory (e.g., `test_docs/` or `docs/tests/`) in the project scope. Each test case must be an independent Markdown file (e.g., `test_docs/feature_name_TEST-001.md`).
2. **Plain Language**: Describe tests in a way that someone (or another agent) without access to the specific codebase could understand the objective and steps.
3. **Structure**:
   - **Test ID/Title**: Unique name for the test.
   - **Objective**: What is being verified.
   - **Pre-conditions**: State required before running (e.g., "User is logged in").
   - **Steps**: Clear, numbered instructions.
   - **Expected Result**: What a "pass" looks like.
4. **Environment Neutrality**: Avoid hardcoding environment-specific details (like local URLs) unless necessary; describe them as variables (e.g., `{{BASE_URL}}`).
5. **Traceability**: Link each plain-language test case to its code implementation (file and line number).

## Example Format
```markdown
### TEST-001: User Login Flow
- **Objective**: Verify that a user can login with valid credentials.
- **Steps**:
  1. Navigate to `/login`.
  2. Enter valid email and password.
  3. Click "Submit".
- **Expected**: Redirected to `/dashboard` with a success toast.
- **Code Reference**: `tests/auth.spec.ts:L45`
```
