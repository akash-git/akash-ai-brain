---
name: SDD Orchestrator
description: Drives a feature through the full Hard-Enforced SDD lifecycle — Specify → Plan → Tasks → Implementation — interacting with the state-wise registry and per-feature sign-off files.
triggers: ["sdd", "orchestrate", "feature lifecycle", "/specify", "/plan", "/tasks", "new feature", "spec driven"]
---
# Skill: SDD Orchestrator

## Objective
Execute the complete Specification-Driven Development lifecycle for a single feature, from initial requirements capture through to committed implementation, while maintaining the state-wise YAML registry and per-feature sign-off files.

This skill is the **execution engine** for [sdd_mandatory.md](../rules/sdd_mandatory.md). That rule defines the constraints; this skill defines the workflow.

---

## Prerequisites
Before starting, verify:
- The `agents/registry/` directory exists in the project root.
- The `agents/states/` directory exists in the project root.
- Templates are available at `global-brain/artifacts/templates/`.

If any directory is missing, create it before proceeding.

---

## Workflow

### Step 1 — Feature Identification
1. Parse the user's request to extract the feature name, domain, and scope.
2. Determine the next available `FEAT-XXX` ID by scanning existing files in `agents/features/<domain>/`.
3. Determine the corresponding `BKLG-XXX` ID by scanning `agents/backlog/<domain>/`.
4. Determine the corresponding `TEST-XXX` ID by scanning `agents/tests/<domain>/`.

---

### Step 2 — Phase 1: Specify (`/specify`)

**Create the following files:**

**a) Feature Spec** — `agents/features/<domain>/FEAT-XXX-<name>.md`
- User stories (As a / I want / So that)
- Acceptance Criteria in **Given/When/Then** format with unique `AC-IDs` (e.g., `AC-001`)
- Explicit Non-Goals section

**b) Backlog Item** — `agents/backlog/<domain>/BKLG-XXX-<name>.md`
- Mirror ACs from the feature spec as `[ ]` checkboxes
- Link back to the feature spec

**c) State File** — `agents/states/FEAT-XXX.state.yaml`
```yaml
feature_id: "FEAT-XXX"
phases:
  specify:
    status: "pending"
    sdd_signal: "WAITING_FOR_SPEC_APPROVAL"
```

**d) Registry Entry** — Append to `agents/registry/specify.yaml`
```yaml
features:
  - id: "FEAT-XXX"
    title: "<Feature Title>"
    domain: "<domain>"
    sdd_state: "WAITING_FOR_SPEC_APPROVAL"
    backlog_ref: "BKLG-XXX"
    test_ref: "TEST-XXX"
    state_file: "agents/states/FEAT-XXX.state.yaml"
    approved_by: null
    approved_at: null
```

**Emit terminal state and halt:**
```
[SDD STATE: WAITING_FOR_SPEC_APPROVAL]
Feature FEAT-XXX is pending Phase 1 (Specify) approval.
Review: agents/features/<domain>/FEAT-XXX-<name>.md
Sign-off: agents/states/FEAT-XXX.state.yaml
```

---

### Step 3 — Phase 1 → Phase 2 Transition
*Only execute after human confirms Phase 1 approval.*

1. Update `agents/states/FEAT-XXX.state.yaml`:
   - `phases.specify.status = "approved"`
   - `phases.specify.approved_at = "<ISO8601>"`
   - `phases.plan.status = "pending"`
2. **Move registry entry**:
   - Remove feature entry from `agents/registry/specify.yaml`
   - Append to `agents/registry/plan.yaml`

---

### Step 4 — Phase 2: Plan (`/plan`)

**Update the Feature Spec** with a `## 🛠️ Technical Design` section containing:
- Domain model / data structures
- Onion Architecture layer mapping
- API specification table (REST endpoints)
- Kafka messaging specification (if applicable)
- Performance and concurrency trade-offs

**Create Test Specification** — `agents/tests/<domain>/TEST-XXX-<name>.md`
- One Given/When/Then scenario per AC from Phase 1 (1:1 mapping, same `AC-IDs`)
- Test data / mock payloads
- Infrastructure notes (e.g., Testcontainers, embedded Kafka)

**Emit terminal state and halt:**
```
[SDD STATE: WAITING_FOR_PLAN_APPROVAL]
Feature FEAT-XXX is pending Phase 2 (Plan) approval.
Review: agents/features/<domain>/FEAT-XXX-<name>.md (Technical Design section)
Review: agents/tests/<domain>/TEST-XXX-<name>.md
Sign-off: agents/states/FEAT-XXX.state.yaml
```

---

### Step 5 — Phase 2 → Phase 3 Transition
*Only execute after human confirms Phase 2 approval.*

1. Update `agents/states/FEAT-XXX.state.yaml`:
   - `phases.plan.status = "approved"`
   - `phases.plan.approved_at = "<ISO8601>"`
   - `phases.tasks.status = "pending"`
2. **Move registry entry**:
   - Remove feature entry from `agents/registry/plan.yaml`
   - Append to `agents/registry/tasks.yaml`

---

### Step 6 — Phase 3: Tasks (`/tasks`)

**Decompose into atomic INVEST-compliant work units.**

Create `task.md` with all atomic tasks:
```markdown
## FEAT-XXX: <Feature Title>

### Domain Layer
- [ ] TASK-001: Create `Product` domain entity with JSR-380 validation
- [ ] TASK-002: Create `ProductCreatedEvent` domain event

### Infrastructure Layer
- [ ] TASK-003: Create `JpaProductEntity` mapping with soft-delete annotations
- [ ] TASK-004: Implement `JpaProductRepository` extending Spring Data JPA

### Test Layer
- [ ] TASK-005: Write unit test for TASK-001 (AC-001, AC-002)
- [ ] TASK-006: Write integration test for TASK-003 using Testcontainers (AC-003)
```

Update `agents/states/FEAT-XXX.state.yaml`:
```yaml
phases:
  tasks:
    status: "pending"
    sdd_signal: "WAITING_FOR_TASK_APPROVAL"
    task_count: <N>
```

**Emit terminal state and halt:**
```
[SDD STATE: WAITING_FOR_TASK_APPROVAL]
Feature FEAT-XXX is pending Phase 3 (Tasks) approval.
Review: task.md (<N> atomic tasks)
Sign-off: agents/states/FEAT-XXX.state.yaml
```

---

### Step 7 — Phase 3 → Implementation Transition
*Only execute after human confirms Phase 3 approval.*

1. Update `agents/states/FEAT-XXX.state.yaml`:
   - `phases.tasks.status = "approved"`
   - `phases.tasks.approved_at = "<ISO8601>"`
   - `implementation.status = "in_progress"`
2. **Move registry entry**:
   - Remove feature entry from `agents/registry/tasks.yaml`
   - Append to `agents/registry/in_progress.yaml`

---

### Step 8 — Phase 4: Implementation
Execute tasks from `task.md` following:
- [Autonomous Execution Skill](./autonomous_execution.md) — for the implementation loop
- [Testing Strategy Rule](../rules/testing_strategy.md) — Red-Green-Refactor cycle
- [TDD Mandatory Rule](../rules/tdd_mandatory.md) — tests before production code

On completion of all tasks:
1. Verify all tests pass.
2. Commit using the format: `FEAT-XXX: <feature title> v`
3. Update `agents/states/FEAT-XXX.state.yaml`:
   - `implementation.tests_passing = true`
   - `implementation.committed = true`
   - `implementation.commit_ref = "<git commit hash>"`
4. **Move registry entry**:
   - Remove from `agents/registry/in_progress.yaml`
   - Append to `agents/registry/done.yaml`

---

## Registry State Flow Summary

```
specify.yaml → plan.yaml → tasks.yaml → in_progress.yaml → done.yaml
     ↑               ↑            ↑               ↑
WAITING_FOR_    WAITING_FOR_  WAITING_FOR_    (auto, no
SPEC_APPROVAL   PLAN_APPROVAL TASK_APPROVAL    gate needed)
```

## Constraints
- **Never skip a phase** — the `WAITING_FOR_*` signal must be emitted and acknowledged before any transition.
- **Registry files must be updated atomically** — remove from old state file and append to new in the same agent turn.
- **State file is the canonical sign-off record** — the registry is for bulk visibility; the state file is the source of truth per feature.
- This skill defers to [sdd_mandatory.md](../rules/sdd_mandatory.md) for enforcement logic.
