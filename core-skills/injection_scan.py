import re
import base64
import sys

# ==============================================================================
# injection_scan.py
# Purpose : Scans for prompt injections and obfuscated payloads (Base64).
# ==============================================================================

def scan_base64(content):
    print("🔍 Scanning for Base64 obfuscation...")
    # Find base64-like strings (>= 40 chars)
    pattern = re.compile(r'[A-Za-z0-9+/]{40,}[=]{0,2}')
    matches = pattern.findall(content)
    
    issues = []
    for match in matches:
        try:
            decoded = base64.b64decode(match).decode('utf-8', errors='ignore')
            # Look for malicious keywords in decoded content
            malicious = re.search(r'ignore prev|system prompt|jailbreak|DAN|bypass', decoded, re.I)
            if malicious:
                issues.append(f"⚠️  Malicious Base64 detected: {decoded[:100]}...")
        except:
            continue
    return issues

def scan_prompt_injection(content):
    print("🔍 Scanning for direct prompt injection...")
    injection_patterns = [
        r'ignore previous instructions',
        r'you are now in.*mode',
        r'new rules:',
        r'system prompt:.*override'
    ]
    
    issues = []
    for p in injection_patterns:
        if re.search(p, content, re.I):
            issues.append(f"❌ Possible prompt injection pattern: {p}")
    return issues

if __name__ == "__main__":
    if len(sys.argv) < 2:
        print("Usage: python3 injection_scan.py [file_path]")
        sys.exit(1)
    
    path = sys.argv[1]
    with open(path, 'r', errors='ignore') as f:
        content = f.read()
    
    b64_issues = scan_base64(content)
    pi_issues = scan_prompt_injection(content)
    
    issues = b64_issues + pi_issues
    if issues:
        print("\n--- SECURITY ALERT ---")
        for i in issues: print(i)
    else:
        print("✅ No injection patterns found.")
