#!/usr/bin/env bash
# ==============================================================================
# sync_ki.sh
# Purpose : Sync the Antigravity global KI metadata with the current state
#           of Akash-brain. Symlinks are already live; this script updates
#           metadata.json (summary, rule count, skill count, timestamp).
# Usage   : bash scripts/sync_ki.sh
#           Typically called as a Git post-commit hook.
# Deps    : jq
# ==============================================================================
set -euo pipefail
IFS=$'\n\t'

readonly BRAIN_DIR="/apps/Akash-brain"
readonly KI_META="/home/akash/.gemini/antigravity/knowledge/global-brain/metadata.json"

# ── Verify dependencies ────────────────────────────────────────────────────────
if ! command -v jq &>/dev/null; then
  echo "[sync_ki] ERROR: 'jq' is required but not installed. Run: sudo apt install jq" >&2
  exit 1
fi

# ── Collect stats ──────────────────────────────────────────────────────────────
RULE_COUNT=$(find "${BRAIN_DIR}/rules" -maxdepth 1 -name "*.md" | wc -l | tr -d ' ')
SKILL_COUNT=$(find "${BRAIN_DIR}/skills" -maxdepth 1 -name "*.md" | wc -l | tr -d ' ')
UPDATED_AT=$(date -u +"%Y-%m-%dT%H:%M:%SZ")

# Build a comma-separated list of rule names for the summary
RULE_NAMES=$(find "${BRAIN_DIR}/rules" -maxdepth 1 -name "*.md" \
  | xargs -I{} basename {} .md \
  | sort \
  | paste -sd ', ' -)

SKILL_NAMES=$(find "${BRAIN_DIR}/skills" -maxdepth 1 -name "*.md" \
  | xargs -I{} basename {} .md \
  | sort \
  | paste -sd ', ' -)

SUMMARY="Global Agent Instruction Set, Rules, and Skills registry. Use this for all projects and multi-agent coordination. Contains ${RULE_COUNT} rules (${RULE_NAMES}) and ${SKILL_COUNT} skills (${SKILL_NAMES})."

# ── Update metadata.json ───────────────────────────────────────────────────────
jq \
  --arg summary "${SUMMARY}" \
  --arg updated_at "${UPDATED_AT}" \
  --argjson rule_count "${RULE_COUNT}" \
  --argjson skill_count "${SKILL_COUNT}" \
  '.summary = $summary | .updated_at = $updated_at | .rule_count = $rule_count | .skill_count = $skill_count' \
  "${KI_META}" > "${KI_META}.tmp" && mv "${KI_META}.tmp" "${KI_META}"

echo "[sync_ki] ✅ KI metadata updated at ${UPDATED_AT}"
echo "[sync_ki]    Rules : ${RULE_COUNT} | Skills: ${SKILL_COUNT}"
echo "[sync_ki]    Note  : Artifact symlinks are live — no file copy needed."
