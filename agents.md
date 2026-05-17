# Omni-Skill Super-Repo Registry

Welcome to the consolidated agent instruction set. This repository is the global standard for high-concurrency, multi-agent development across all projects.

---

## 1. Discovery Layer
- **[Master Registry](./capabilities.json)**: The index of all available skills and tech stacks.

---

## 2. Knowledge Layer ([/skills](./skills/))
Modular skills for the AI to invoke.

### Core Execution
- [SDD Orchestrator](./skills/sdd_orchestrator.md): **Primary skill.** Drives the full Specification-Driven Development lifecycle (Specify → Plan → Tasks → Implementation).
- [Autonomous Execution](./skills/autonomous_execution.md): Multi-step task automation with self-correction loops.
- [Test Execution](./skills/test_execution.md): TDD, E2E frameworks, and Android automation.

### Architecture & Infrastructure
- [Architecture Design](./skills/architecture_design.md): System design and component modelling.
- [MCP Integration](./skills/mcp_integration.md): Model Context Protocol tool integration.

### Knowledge Management
- [Skill Generator](./skills/skill_generator.md): Automated skill extraction from successful workflows.
- [Memory Sync](./skills/memory_sync.md): Cross-machine brain synchronization.
- [Research](./skills/research.md): Structured information gathering and synthesis.
- [Reasoning Patterns](./skills/reasoning_patterns.md): Objectivity, dissent, and structured thinking.

### Tooling & Operations
- [Model Router](./skills/model_router.md): Multi-model task delegation logic.
- [Tool Manager](./skills/tool_manager.md): Tool lifecycle and capability management.

### Legacy / Specialized
- [Git Architect](./skills/git_architect.md): Advanced version control logic.
- [Nyquist Auditor](./skills/nyquist_auditor.md): Performance and security auditing.
- [Injection Scan](./skills/injection_scan.md): Adversarial security scanning.
- [Office Automator](./skills/office_automator.md): Programmatic doc processing.

---

## 3. Rule Layer ([/rules](./rules/))
Consolidated guidelines for all technologies and reasoning. Listed in **priority order** — higher rules override lower ones.

| Priority | Rule | Purpose |
|---|---|---|
| 🔴 1 (Highest) | [sdd_mandatory.md](./rules/sdd_mandatory.md) | Hard-Enforced SDD 3-phase sign-off protocol |
| 🔴 2 | [core_directives.md](./rules/core_directives.md) | The Brain Constitution — master execution hierarchy |
| 🟠 3 | [anti_hallucination.md](./rules/anti_hallucination.md) | Accuracy and evidence standards |
| 🟠 4 | [safety.md](./rules/safety.md) | Harm prevention and ethical constraints |
| 🟡 5 | [testing_strategy.md](./rules/testing_strategy.md) | Agentic TDD and Red-Green-Refactor |
| 🟡 6 | [tdd_mandatory.md](./rules/tdd_mandatory.md) | Mandatory unit test coverage |
| 🟡 7 | [test_documentation.md](./rules/test_documentation.md) | Plain-language test documentation |
| 🟡 8 | [continuous_flow.md](./rules/continuous_flow.md) | AUTO_FLOW cycle (deferred to SDD for new features) |
| 🟢 9 | [task_management.md](./rules/task_management.md) | Task tracking standards |
| 🟢 10 | [git_workflow.md](./rules/git_workflow.md) | Branching and commit conventions |
| 🟢 11 | [multi_agent.md](./rules/multi_agent.md) | Multi-agent coordination |
| 🟢 12 | [context_engineering.md](./rules/context_engineering.md) | Context-first research patterns |
| 🟢 13 | [model_selection.md](./rules/model_selection.md) | L1/L2/L3 model tier routing |
| ⚪ 14 | [code_style.md](./rules/code_style.md) | Code formatting conventions |
| ⚪ 15 | [solid_principles.md](./rules/solid_principles.md) | SOLID design principles |
| ⚪ 16 | [complexity_management.md](./rules/complexity_management.md) | KISS / YAGNI enforcement |
| ⚪ 17 | [dependency_management.md](./rules/dependency_management.md) | Dependency hygiene |
| ⚪ 18 | [refactoring.md](./rules/refactoring.md) | Safe refactoring patterns |
| ⚪ 19 | [performance.md](./rules/performance.md) | Performance standards |
| ⚪ 20 | [observability.md](./rules/observability.md) | Logging, metrics, tracing |
| ⚪ 21 | [infrastructure.md](./rules/infrastructure.md) | Docker and deployment standards |
| ⚪ 22 | [secrets_handling.md](./rules/secrets_handling.md) | Secrets and credential management |
| ⚪ 23 | [bash_style.md](./rules/bash_style.md) | Shell scripting conventions |
| ⚪ 24 | [communication.md](./rules/communication.md) | Agent-to-human communication style |
| ⚪ 25 | [accessibility.md](./rules/accessibility.md) | Accessibility standards |
| ⚪ 26 | [i18n.md](./rules/i18n.md) | Internationalization |

---

## 4. Project Directory Standard (Backend Microservices)

> Promoted from `ecomm_ms` conventions — the canonical directory structure for all backend microservice projects.

```
agents/
  Agent.md                        # Agent persona, mission, tech stack summary
  Rules.md                        # Project-specific rules (status lifecycle, constraints)
  Tech.md                         # Technology stack details
  Decisions.md                    # ADR index

  features/<domain>/              # Phase 1+2: Feature specs with ACs & technical design
    FEAT-XXX-<name>.md

  backlog/<domain>/               # Phase 1: Backlog items with AC checklist
    BKLG-XXX-<name>.md

  tests/<domain>/                 # Phase 2: Given/When/Then test specifications
    TEST-XXX-<name>.md

  adrs/                           # Architectural Decision Records
    NNN-<decision>.md

  templates/                      # Canonical scaffolding templates
    feature_template.md
    backlog_template.md
    test_template.md
    decision_template.md

  registry/                       # SDD State-Wise Registry (one file per lifecycle state)
    specify.yaml                  # Features in Phase 1 — WAITING_FOR_SPEC_APPROVAL
    plan.yaml                     # Features in Phase 2 — WAITING_FOR_PLAN_APPROVAL
    tasks.yaml                    # Features in Phase 3 — WAITING_FOR_TASK_APPROVAL
    in_progress.yaml              # Features in active implementation
    done.yaml                     # Completed features (audit log)

  states/                         # Per-feature phase sign-off files
    FEAT-XXX.state.yaml           # Canonical sign-off sheet for each feature
```

> **Global templates** for `registry/` and `states/` live at `global-brain/artifacts/templates/`.

---

## 5. Implementation Plan Delegation Logic

When generating an implementation plan, tag each task with a `Model_Tier` based on complexity and resource cost:

| Task Category | Model Tier | Trigger Criteria |
|---|---|---|
| **Architectural Design** | L3 (Cloud) | Designing Kafka schemas, JVM memory tuning, concurrency strategy. |
| **Core Logic / Implementation** | L2 (Local/Hybrid) | Writing Java classes, implementing business logic, unit tests. |
| **Boilerplate & Docs** | L1 (Local/GPU) | YAML configs, README updates, standard CRUD methods. |
| **Validation & Scrubbing** | L1 (Local/GPU) | PII detection, syntax checking, linting. |

---

## 6. Execution Layer ([/core-skills](./core-skills/))
Executable scripts for "Compiled Skills":
- `git_architect.sh`, `nyquist_auditor.py`, `memory_sync.sh`, `office_automator.py`, `injection_scan.py`, `model_router.py`

---

*Powered by the Compiled Skill Pattern and Hard-Enforced SDD. Use 'Call-by-Reference' to save tokens.*
