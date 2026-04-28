---
name: Office Automator
description: Programmatic editing of PDF, DOCX, XLSX, and PPTX.
triggers: ["edit pdf", "create report", "update spreadsheet", "office automation"]
---
# Skill: Office Automator

## Objective
Automate the generation and modification of business documents and reports without a GUI.

## Workflow
1. **Identify**: Determine the target file type and required action.
2. **Execute**: Call the core python logic to perform the modification.
3. **Verify**: Review the updated file metadata or content.

## Execution
`python3 core-skills/office_automator.py [type] [action] [path] [data]`

## Constraints
- Requires the Python "Office" environment (`python-docx`, `openpyxl`, `pypdf`).
- Large files should be processed in chunks to avoid memory issues.
