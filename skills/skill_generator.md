---
name: Skill Generator
description: Automates the extraction of successful workflows into reusable SKILL.md or RULE.md files.
triggers: ["generate skill", "extract skill", "save workflow", "create rule"]
---
# Skill: Skill Generator

## Objective
Distill successful development patterns and workflows from the current session into permanent, reusable knowledge items in the `akash-brain` repository.

## Workflow

1. **Pattern Identification**:
   - At the end of a successful task, review the `task.md` and `walkthrough.md`.
   - Identify steps that were particularly effective or patterns that are likely to be reused in future tasks.

2. **Scaffolding**:
   - Use the standard `SKILL.md` template with YAML frontmatter.
   - **Required Metadata**:
     - `name`: Human-readable name of the skill/rule.
     - `description`: A one-sentence summary of what the skill does.
     - `triggers`: Keywords or phrases that should trigger this skill.

3. **Content Extraction (Compiled Skills Pattern)**:
   - Convert the steps from the `walkthrough.md` into general-purpose instructions.
   - **CRITICAL**: If the skill involves complex logic, repetitive steps, or multi-step tool execution, you MUST abstract this logic into an executable Python or Bash script (e.g., `core-skills/my_new_skill.py`).
   - The markdown file should serve as a semantic wrapper and "pointer" to this script (the "Call-by-Reference" pattern), rather than holding a massive prompt.
   - Add a "Constraints" section to define when the skill should NOT be used.

4. **Review & Refinement**:
   - Present the drafted skill to the user for feedback.
   - Ensure it doesn't duplicate existing skills in `akash-brain/skills/`.

5. **Registration**:
   - Save the file to `/apps/Akash-brain/skills/[skill_name].md` or `/apps/Akash-brain/rules/[rule_name].md`.
   - Run `bash scripts/sync_ki.sh` to update the global KI metadata.

## Example Template

```markdown
---
name: [Skill Name]
description: [Brief summary]
triggers: ["trigger1", "trigger2"]
---
# Skill: [Skill Name]

## Objective
[Objective description]

## Workflow
1. [Step 1]
2. [Step 2]
...

## Verification
- [Verification step 1]
```
