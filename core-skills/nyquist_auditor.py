import os
import sys
import re

# ==============================================================================
# nyquist_auditor.py
# Purpose : Adversarial performance and security auditing for the codebase.
# ==============================================================================

def audit_performance(path):
    print(f"🚀 Auditing performance in {path}...")
    issues = []
    
    # Check for N+1 query patterns in Java (Hibernate/JPA)
    n_plus_one_pattern = re.compile(r'FetchType\.EAGER|@ManyToMany|@OneToMany\(.*fetch\s*=\s*FetchType\.EAGER')
    
    # Check for blocking calls in Virtual Thread context
    blocking_pattern = re.compile(r'synchronized|Thread\.sleep|LockSupport\.park')

    for root, _, files in os.walk(path):
        for file in files:
            if file.endswith(".java"):
                filepath = os.path.join(root, file)
                with open(filepath, 'r') as f:
                    content = f.read()
                    if n_plus_one_pattern.search(content):
                        issues.append(f"⚠️ Potential N+1 query: {file}")
                    if blocking_pattern.search(content):
                        issues.append(f"⚠️ Blocking call detected (Check pinning): {file}")
    
    return issues

def audit_security(path):
    print(f"🔒 Auditing security in {path}...")
    issues = []
    # Basic secret detection
    secret_pattern = re.compile(r'password|secret|key|token|apikey', re.IGNORECASE)
    
    for root, _, files in os.walk(path):
        for file in files:
            if file.endswith((".java", ".properties", ".yaml", ".yml", ".json")):
                filepath = os.path.join(root, file)
                if ".git" in filepath: continue
                with open(filepath, 'r', errors='ignore') as f:
                    for i, line in enumerate(f, 1):
                        if secret_pattern.search(line) and "=" in line:
                            issues.append(f"❌ Possible secret at {file}:{i}")
    return issues

if __name__ == "__main__":
    target = sys.argv[1] if len(sys.argv) > 1 else "."
    perf_issues = audit_performance(target)
    sec_issues = audit_security(target)
    
    print("\n--- AUDIT REPORT ---")
    for issue in perf_issues + sec_issues:
        print(issue)
    
    if not (perf_issues or sec_issues):
        print("✅ No critical issues found.")
