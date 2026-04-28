---
name: Complexity Management
description: Global standards and constraints for Complexity Management.
triggers: ["rule", "complexity management"]
---
# Rule: Complexity Management

## Objective
Keep code simple and easy to reason about by limiting cognitive and cyclomatic complexity.

## Cyclomatic Complexity
- **Target**: Keep cyclomatic complexity per function below **10**.
- **Actions**:
  - Break down complex `if/else` or `switch` blocks into smaller functions.
  - Avoid deeply nested loops (refactor into map/filter/reduce or separate functions).
  - Use early returns to reduce indentation levels.

## Cognitive Complexity
- **Indentation**: Avoid nesting more than **3** levels deep.
- **Function Size**: Aim for functions no longer than **20-30** lines.
- **Parameters**: Limit functions to **3-4** parameters (use objects for more).

## Recommendations
- **DRY (Don't Repeat Yourself)**: Abstract redundant logic into shared utilities.
- **KISS (Keep It Simple, Stupid)**: Favor readable code over clever, "one-liner" hacks.
- **YAGNI (You Ain't Gonna Need It)**: Don't over-engineer for features that aren't currently required.
