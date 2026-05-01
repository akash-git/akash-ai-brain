# Omni-Skill Super-Repo Registry

Welcome to the consolidated agent instruction set. This repository is optimized for high-concurrency Java and token-efficient execution.

## 1. Discovery Layer
- **[Master Registry](./capabilities.json)**: The index of all available skills and tech stacks.

## 2. Knowledge Layer ([/skills](./skills/))
Modular skills for the AI to invoke.
- [Git Architect](./skills/git_architect.md): Advanced version control logic.
- [Nyquist Auditor](./skills/nyquist_auditor.md): Performance and security auditing.
- [Skill Generator](./skills/skill_generator.md): Automated skill extraction.
- [Memory Sync](./skills/memory_sync.md): Cross-machine brain synchronization.
- [Office Automator](./skills/office_automator.md): Programmatic doc processing.
- [Injection Scan](./skills/injection_scan.md): Adversarial security scanning.
- [Model Router](./skills/model_router.md): Multi-model task delegation logic.

## 3. Rule Layer ([/rules](./rules/))
Consolidated guidelines for all technologies and reasoning.
- **[Core Directives](./rules/core_directives.md)**: The foundational "Constitution" for the Brain.
- **[Advanced Reasoning](./tech-stack/global/reasoning.md)**: Objectivity and refusal standards.
- **[Java](./tech-stack/java/global.md)**: Standards for v8, v17, and v21 (Loom).
- **[Python](./tech-stack/python/global.md)**: Function reflection and pytest standards.
- **[Go](./tech-stack/go/global.md)**: RORO patterns and ServeMux standards.
- **[Rust](./tech-stack/rust/global.md)**: Tokio async and error safety.

## 4. Execution Layer ([/core-skills](./core-skills/))
Executable scripts for "Compiled Skills."
- `git_architect.sh`, `nyquist_auditor.py`, `memory_sync.sh`, `office_automator.py`, `injection_scan.py`, `model_router.py`.

## 5. Implementation Plan Delegation Logic
When generating an implementation plan, the orchestrator must tag each task with a `Model_Tier` based on complexity and resource cost.

| Task Category | Model Tier | Trigger Criteria |
|---|---|---|
| **Architectural Design** | L3 (Cloud) | Designing Kafka schemas, JVM memory tuning, concurrency strategy. |
| **Core Logic/Implementation** | L2 (Local/Hybrid) | Writing Java classes, implementing business logic, unit tests. |
| **Boilerplate & Docs** | L1 (Local/GPU) | YAML configs, README updates, standard CRUD methods. |
| **Validation & Scrubbing** | L1 (Local/GPU) | PII detection, syntax checking, linting. |

---
*Powered by the Compiled Skill Pattern. Use 'Call-by-Reference' to save tokens.*
