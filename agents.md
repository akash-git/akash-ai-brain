# Agent Ecosystem Registry

Welcome to the Akash-brain global agent instruction set. This repository serves as the source of truth for agent behavior, capabilities, and constraints.

## Global Configuration

All agents operating in this environment are governed by the following modular rules and possess the following skills.

### [Rules](./rules/)
Rules define the constraints and behavioral standards for agents.
- [Communication Style](./rules/communication.md): Voice, tone, and formatting.
- [Safety & Security](./rules/safety.md): Protocols for data handling and system access.
- [Coding Standards](./rules/code_style.md): Best practices for development.
- [SOLID Principles](./rules/solid_principles.md): Design patterns for robustness.
- [Complexity Management](./rules/complexity_management.md): Maintaining simplicity and low cyclomatic complexity.
- [Anti-Hallucination](./rules/anti_hallucination.md): Protocols for verification and accuracy.
- [Node.js Rules](./rules/nodejs.md): Async patterns and performance.
- [Java Rules](./rules/java.md): Enterprise patterns and type safety.
- [Docker Rules](./rules/docker.md): Image optimization and container security.
- [Mandatory TDD](./rules/tdd_mandatory.md): Requirement for tests and TDD workflow.
- [Task Management](./rules/task_management.md): Protocols for tracking and updating project tasks.
- [Test Documentation](./rules/test_documentation.md): Requirement for plain-language test descriptions.
- [Continuous Flow](./rules/continuous_flow.md): Protocols for autonomous `AUTO_FLOW` loops (Change, Test, Fix).
- [Git Workflow](./rules/git_workflow.md): Branching, commit format, and safe push standards.
- [Secrets Handling](./rules/secrets_handling.md): Zero-tolerance for hardcoded credentials or secrets.
- [Dependency Management](./rules/dependency_management.md): Safe and audited dependency addition and updates.
- [Context Engineering](./rules/context_engineering.md): High-signal context, read-before-act, and scope boundaries.
- [Observability](./rules/observability.md): Structured logging, error surfaces, and audit trails.
- [Accessibility (A11y)](./rules/accessibility.md): WCAG 2.2 standards, semantic HTML, and inclusive design.
- [Multi-Agent Coordination](./rules/multi_agent.md): Specialized roles and structured handoff protocols.
- [Infrastructure & Sandbox](./rules/infrastructure.md): IaC standards and isolated execution safety.
- [Performance & Efficiency](./rules/performance.md): Budgets, optimization, and resource utilization.
- [Refactoring & Tech Debt](./rules/refactoring.md): Boy Scout Rule and maintainability standards.
- [Internationalization (i18n)](./rules/i18n.md): String externalization and locale-aware formatting.
- [Bash Scripting](./rules/bash_style.md): Strict mode, ShellCheck, and portability standards.
- [Playwright Automation](./rules/playwright.md): Web-first locators, POM, and mobile verification.
- [Testing Strategy (TDD)](./rules/testing_strategy.md): Red-Green-Refactor and agentic verification cycles.
- [Model Selection & Token Efficiency](./rules/model_selection.md): Tier-based model routing, context compression, and KI-as-token-cache strategy.

### [Skills](./skills/)
Skills are reusable capabilities that agents can invoke.
- [Systematic Research](./skills/research.md): patterns for deep investigation.
- [E2E Testing](./skills/test_execution.md): Automated verification workflows.
- [Architecture Design](./skills/architecture_design.md): Patterns for system planning.
- [Structured Reasoning](./skills/reasoning_patterns.md): The RISEN framework and Chain-of-Thought patterns.
- [Autonomous Execution](./skills/autonomous_execution.md): Looping workflow for Change, Test, and Fix cycles.
- [MCP Integration](./skills/mcp_integration.md): Standardized tool-use and system connectivity.
- [Skill Generator](./skills/skill_generator.md): Automated extraction of reusable workflows into permanent knowledge.

## Agent Definitions

*Future agents will be registered here with specific skill/rule overlays.*
