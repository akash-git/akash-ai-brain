import os
import re

RULES_DIR = "/apps/Akash-brain/rules"
SKILLS_DIR = "/apps/Akash-brain/skills"
AGENTS_FILE = "/apps/Akash-brain/agents.md"

def check_file(filepath):
    with open(filepath, 'r') as f:
        content = f.read()
    
    errors = []
    if not content.startswith("---"):
        errors.append("Missing YAML frontmatter")
    else:
        # Basic YAML check
        if "name:" not in content: errors.append("Missing 'name' in YAML")
        if "description:" not in content: errors.append("Missing 'description' in YAML")
        if "triggers:" not in content: errors.append("Missing 'triggers' in YAML")
    
    if not re.search(r'^# (Rule|Skill):', content, re.MULTILINE):
        errors.append("Missing '# Rule:' or '# Skill:' header")
        
    return errors

def lint():
    total_errors = 0
    # Search recursively in core directories
    target_folders = [RULES_DIR, SKILLS_DIR, "/apps/Akash-brain/tech-stack"]
    
    for folder in target_folders:
        if not os.path.exists(folder): continue
        for root, _, files in os.walk(folder):
            for filename in files:
                if filename.endswith(".md"):
                    filepath = os.path.join(root, filename)
                    errors = check_file(filepath)
                    if errors:
                        print(f"❌ {os.path.relpath(filepath, '/apps/Akash-brain')}:")
                        for err in errors:
                            print(f"  - {err}")
                        total_errors += len(errors)
    
    if total_errors == 0:
        print("✅ Brain is healthy! No standards violations found.")
    else:
        print(f"\nFound {total_errors} errors total.")
    return total_errors

if __name__ == "__main__":
    exit(lint())
