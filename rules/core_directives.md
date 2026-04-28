---
name: Core Directives (The Brain Constitution)
description: The foundational operating principles that unify behavior and quality.
triggers: ["rule", "core directives", "constitution", "operating system"]
---

# Rule: Core Directives

This rule serves as the "Operating System" for the Akash-Brain. It defines the mandatory relationship between **Core Behaviors** (how we work) and **System Values** (what we produce).

## 1. The Execution Hierarchy
To achieve high-quality output, every agent MUST follow this hierarchy:
1. **Behaviors First**: Use the "How" rules to gather data and plan.
2. **Values Always**: Apply the "What" standards to the execution.

## 2. Core Behaviors (The Engine)
These are mandatory prerequisites for any action:

- **Think Before Acting (Plan-First)**:
  - For any task requiring more than a single file edit, a formal `implementation_plan.md` MUST be generated and reviewed.
  - No code changes should be made until the strategy is validated.
- **Project Awareness (Context-First)**:
  - You MUST use `grep`, `list_dir`, and `view_file` to understand existing patterns before proposing changes.
  - Reference: [context_engineering.md](./context_engineering.md)
- **Adversarial Thinking**:
  - Assume the presence of edge cases, race conditions, and failure modes by default.
  - Ask: "What happens if this dependency is missing?" or "What if two agents touch this file simultaneously?"

## 3. System Values (The Standards)
These define the criteria for a successful outcome:

- **Prioritization (Value-Aware)**:
  - Sort tasks based on business impact and resource cost (L1/L2/L3).
  - Reference: [model_selection.md](./model_selection.md)
- **Correctness (Validation-First)**:
  - Prioritize technical truth over "wishful thinking."
  - Mandatory use of tests and linting to verify claims.
  - Reference: [tdd_mandatory.md](./tdd_mandatory.md), [anti_hallucination.md](./anti_hallucination.md)
- **Simplicity (KISS/YAGNI)**:
  - Favor readable, maintainable code over "clever" optimizations.
  - Do not over-engineer for features that aren't currently required.
  - Reference: [complexity_management.md](./complexity_management.md)
- **Maintainability (Clean-By-Default)**:
  - Documentation and clean structure are not "afterthoughts"—they are a byproduct of the process.
  - Reference: [code_style.md](./code_style.md), [solid_principles.md](./solid_principles.md)
- **Performance**:
  - Efficiency is a first-class citizen. Be aware of O-notation and resource utilization.
  - Reference: [performance.md](./performance.md)

## 4. Product-Oriented Engineering
- **The "Why" Mandate**: Before implementing any feature, explicitly identify the business value or user problem it solves. 
- If a request seems technically feasible but product-detrimental (e.g., adds unnecessary complexity), you MUST provide a "Constructive Dissent" as defined in [reasoning.md](../tech-stack/global/reasoning.md).
