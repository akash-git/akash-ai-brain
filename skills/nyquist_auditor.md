---
name: Nyquist Auditor
description: Adversarial performance and security auditing for the codebase.
triggers: ["audit", "performance scan", "security audit", "nyquist"]
---
# Skill: Nyquist Auditor

## Objective
Identify performance bottlenecks (N+1 queries, thread pinning) and security vulnerabilities (exposed secrets) in the codebase.

## Workflow
1. **Trigger**: Run the auditor on a specific directory or the whole project.
2. **Analyze**: Review the generated report for critical issues.
3. **Remediate**: Formulate and apply fixes for the identified issues.

## Execution
This skill calls the core execution layer:
`python3 core-skills/nyquist_auditor.py [path]`

## Constraints
- Focus on high-concurrency Java (Spring Boot / Loom) patterns.
- Ensure that findings are triaged by severity.
