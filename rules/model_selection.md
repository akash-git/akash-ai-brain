---
name: Model Selection & Token Efficiency
description: Global standards and constraints for Model Selection & Token Efficiency.
triggers: ["rule", "model selection & token efficiency"]
---
# Rule: Model Selection & Token Efficiency

## Objective
Minimize token spend and cost by routing tasks to the cheapest capable model, escalating only when complexity demands it.

## Model Tiers (Antigravity Context)

| Tier | Models | Best For |
|---|---|---|
| **T1 — Fast** | Gemini Flash | Simple lookups, formatting, single-file edits, yes/no decisions, summarization |
| **T2 — Balanced** | Gemini Pro | Multi-file reasoning, architecture questions, medium-complexity debugging |
| **T3 — Deep** | Claude Sonnet / Opus | Complex multi-step reasoning, ambiguous requirements, large refactors, cross-repo analysis |

## Guidelines

### 1. Default to T1 (Flash)
- Start every task on the **lowest capable tier**.
- Flash is the default for:
  - Single-file edits with clear intent.
  - Grep/search/list tasks.
  - Generating boilerplate from an existing pattern.
  - Updating documentation or comments.
  - Reviewing a diff for obvious errors.

### 2. Escalate to T2 (Pro) When
- The task spans **3+ files** with inter-dependencies.
- The output requires **understanding project architecture**.
- Flash produces an incorrect or incomplete answer in 1 retry.
- The task involves **integration or strategy** decisions.

### 3. Escalate to T3 (Claude) When
- The task requires **deep chain-of-thought reasoning** (e.g., debugging a race condition, designing a system).
- The problem is ambiguous and requires back-and-forth clarification reasoning.
- Flash and Pro have both failed on the same task.
- A **large context window** is required (long logs, full codebase scan).

### 4. Never Over-Provision
- Do **not** open a Claude/Opus session for tasks a Flash model can handle.
- Do **not** leave a high-tier session running; close and switch down once the hard reasoning is done.

### 5. Context Compression Before Escalation
Before escalating to a higher tier, **compress context**:
1. Summarize the problem into 3–5 bullet points.
2. Reference relevant KI files by path (do not re-paste their content).
3. State the exact failure or ambiguity that requires escalation.
4. Pass only the relevant file excerpts, not entire files.

### 6. KI as a Token Cache
- **Knowledge Items (KIs)** are your persistent token cache. Anything learned in a high-tier session that may be reused MUST be written to a KI.
- Before starting any non-trivial task, check KIs first — this avoids re-spending tokens re-deriving knowledge.
- After a deep session, distill findings into the KI system for future Flash-tier retrieval.

### 7. Conversation Scoping
- Keep each conversation **single-purpose**. Long, multi-topic conversations bloat the context window unnecessarily.
- When a topic shifts significantly, start a **new conversation** so the model only loads relevant context.
- Archive resolved conversations; do not leave stale task context active.

### 8. Prompt Efficiency
- Avoid re-explaining project context in every message — rely on KIs for that.
- Use **precise, constrained prompts**: "Edit only lines 12–30 of file X" beats "look at file X and fix it."
- For repeated operations, create a **`.autoflow` manifest** and reuse it rather than issuing fresh prompts.

## Decision Flowchart

```
Task arrives
    │
    ▼
Is it in a KI already? ──YES──► Use KI, stay on Flash
    │ NO
    ▼
Single file + clear intent? ──YES──► Flash (T1)
    │ NO
    ▼
Multi-file, known architecture? ──YES──► Pro (T2)
    │ NO
    ▼
Ambiguous / deep reasoning needed? ──YES──► Claude (T3)
    │
    ▼
After task: write learnings to KI
```

## Post-Session Protocol
After any T2/T3 session:
1. Distill key findings into a KI or update an existing rule/skill in `Akash-brain`.
2. Close the high-tier session.
3. Future reference to those findings costs T1 tokens only.
