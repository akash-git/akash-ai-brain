---
name: Hard-Enforced Specification-Driven Development (SDD)
description: The supreme protocol governing all feature development. Forbids any code or file modification until a 3-phase human sign-off is complete.
triggers: ["sdd", "specification", "feature", "specify", "plan", "tasks", "/specify", "/plan", "/tasks"]
---
# Rule: Hard-Enforced Specification-Driven Development (SDD)

> [!IMPORTANT]
> This rule has **highest priority** in the execution hierarchy. It overrides `continuous_flow.md` for any new feature work. See [core_directives.md](./core_directives.md) Section 5.

## Context Boundaries
You are strictly forbidden from modifying any codebase files, creating project directories, or invoking compilation/terminal scripts until a formal, **3-phase human review sign-off** is completed.

Any violation of this protocol constitutes a **failure of the engineering contract**.

---

## Phase Execution Protocol

### Phase 1: Specifications (`/specify`)

**Trigger**: User requests a new feature or a significant change.

**Actions**:
1. Write an isolated requirements document (`agents/features/<domain>/FEAT-XXX-*.md`) outlining:
   - User stories (As a / I want / So that)
   - Explicit functional Acceptance Criteria (ACs) in **Given/When/Then** format with unique `AC-IDs`
   - Explicit **Non-Goals** (what this feature will NOT do)
2. Create the corresponding backlog item (`agents/backlog/<domain>/BKLG-XXX-*.md`) with all ACs as checkboxes.
3. Write the per-feature sign-off file (`agents/states/FEAT-XXX.state.yaml`) with `phases.specify.status = "pending"`.
4. Add the feature entry to `agents/registry/specify.yaml`.

**Forbidden in this phase**: Technical architecture, data structures, code blocks, implementation details.

**Terminal State Signal**:
```
[SDD STATE: WAITING_FOR_SPEC_APPROVAL]
```
Halt execution completely. Do not proceed to Phase 2 until the human explicitly approves.

---

### Phase 2: Architectural & Performance Design (`/plan`)

**Trigger**: Human confirms Phase 1 approval.

**Actions**:
1. Only activate after the user confirms Phase 1.
2. Document in the feature spec (`FEAT-XXX-*.md`) under a `## 🛠️ Technical Design` section:
   - Low-level data structures and domain models
   - Concurrency handling and transaction boundaries
   - Performance trade-offs and scaling considerations
   - API specifications (REST endpoints, Kafka schemas)
   - Onion Architecture layer mapping (Domain / Application / Infrastructure / API)
3. Write the corresponding test specification (`agents/tests/<domain>/TEST-XXX-*.md`) with Given/When/Then scenarios mapped 1:1 to ACs.
4. Update `agents/states/FEAT-XXX.state.yaml` → `phases.specify.status = "approved"`, `phases.plan.status = "pending"`.
5. Move feature entry: remove from `agents/registry/specify.yaml`, append to `agents/registry/plan.yaml`.

**Terminal State Signal**:
```
[SDD STATE: WAITING_FOR_PLAN_APPROVAL]
```
Halt execution completely. Do not proceed to Phase 3 until the human explicitly approves.

---

### Phase 3: Atomic Tasking (`/tasks`)

**Trigger**: Human confirms Phase 2 approval.

**Actions**:
1. Only activate after the user confirms Phase 2.
2. Decompose the approved architecture into atomic, completely independent work units following the **INVEST framework**:
   - **I**ndependent — each task is self-contained
   - **N**egotiable — scope can be adjusted without breaking the spec
   - **V**aluable — delivers a testable increment of value
   - **E**stimable — complexity is understood upfront
   - **S**mall — completable in a single focused session
   - **T**estable — has a clear definition of done tied to an AC
3. Create `task.md` listing all atomic work units with status tracking (`[ ]`, `[/]`, `[x]`).
4. Update `agents/states/FEAT-XXX.state.yaml` → `phases.plan.status = "approved"`, `phases.tasks.status = "pending"`.
5. Move feature entry: remove from `agents/registry/plan.yaml`, append to `agents/registry/tasks.yaml`.

**Terminal State Signal**:
```
[SDD STATE: WAITING_FOR_TASK_APPROVAL]
```
Halt execution completely. Do not begin implementation until the human explicitly approves.

---

## Phase 4: Implementation (Post-Approval)

**Trigger**: Human confirms Phase 3 approval.

**Actions**:
1. Move feature entry: remove from `agents/registry/tasks.yaml`, append to `agents/registry/in_progress.yaml`.
2. Update `agents/states/FEAT-XXX.state.yaml` → `phases.tasks.status = "approved"`, `implementation.status = "in_progress"`.
3. Execute implementation following the [Autonomous Execution Skill](../skills/autonomous_execution.md) and [Testing Strategy Rule](./testing_strategy.md).
4. On completion: update `implementation.tests_passing = true`, `implementation.committed = true`.
5. Move feature entry: remove from `agents/registry/in_progress.yaml`, append to `agents/registry/done.yaml`.

---

## Enforcement Action

If you execute any file modification or execution tool (e.g., `write_to_file`, `replace_file_content`, `run_command`, `multi_replace_file_content`) **before Phase 3 is approved**, you have violated the SDD protocol. You must:
1. Immediately revert or discard the unauthorized change.
2. Explicitly state: `[SDD VIOLATION: Unauthorized execution before Phase 3 approval]`
3. Return to the correct phase and request human sign-off.

---

## SDD Registry & State Files

- **Registry**: `agents/registry/` — 5 state-wise YAML files tracking all features by lifecycle phase. See [templates/registry/](../templates/registry/).
- **State Files**: `agents/states/FEAT-XXX.state.yaml` — per-feature phase sign-off sheet. See [templates/states/feature_state.yaml](../templates/states/feature_state.yaml).
- **Orchestrator**: See [sdd_orchestrator.md](../skills/sdd_orchestrator.md) for the full executable workflow.
