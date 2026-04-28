---
name: Secrets & Credentials Handling
description: Global standards and constraints for Secrets & Credentials Handling.
triggers: ["rule", "secrets & credentials handling"]
---
# Rule: Secrets & Credentials Handling

## Objective
Ensure secrets and credentials are never exposed, hardcoded, or logged by agents operating on this system.

## Guidelines

1. **Never Hardcode Secrets**:
   - Do not write API keys, tokens, passwords, or any credentials directly into source code, config files, or prompts.
   - If a file requires a secret, use environment variable references (e.g., `process.env.API_KEY`, `$MY_SECRET`).

2. **Runtime Injection Only**:
   - Secrets must be injected at runtime via `.env` files (never committed to Git), shell environment variables, or a secrets manager.
   - Always verify that `.env` and any `*.secret` or `*credentials*` files are listed in `.gitignore`.

3. **Detection Before Commit**:
   - Before committing, scan for potential secret patterns (API keys, private keys, tokens).
   - Common patterns to flag: strings matching `sk-`, `pk_`, `AIza`, `Bearer `, PEM headers, or base64-encoded strings longer than 64 chars in config files.

4. **No Logging of Secrets**:
   - Never log secret values, even during debugging. Redact sensitive fields in any output.

5. **Least Privilege**:
   - When configuring credentials for a task, use the minimal scope required. Prefer read-only tokens where write access is not needed.
