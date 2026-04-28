#!/usr/bin/env bash
# ==============================================================================
# sync_project_ki.sh
# Purpose : Sync project-specific memory to an Antigravity Knowledge Item (KI)
# ==============================================================================
set -euo pipefail

# ── Configuration ──────────────────────────────────────────────────────────────
readonly CONFIG_FILE="/apps/Akash-brain/config/memory.json"
if [[ ! -f "$CONFIG_FILE" ]]; then
    echo "[sync_project_ki] ERROR: Config file not found at $CONFIG_FILE" >&2
    exit 1
fi

BRAINS_ROOT=$(jq -r '.project_brains_root' "$CONFIG_FILE")
KNOWLEDGE_ROOT="/home/akash/.gemini/antigravity/knowledge"

# ── Path Resolution ────────────────────────────────────────────────────────────
WORKSPACE_ROOT=$(git rev-parse --show-toplevel 2>/dev/null || pwd)
PATH_SLUG=$(echo "$WORKSPACE_ROOT" | sed 's|^/||' | sed 's|/|-|g')
PROJECT_LOG_DIR="${BRAINS_ROOT}/${PATH_SLUG}/logs"

if [[ ! -d "$PROJECT_LOG_DIR" ]]; then
    echo "[sync_project_ki] ERROR: No logs found for project at $PROJECT_LOG_DIR" >&2
    exit 1
fi

KI_ID="project-${PATH_SLUG}"
KI_DIR="${KNOWLEDGE_ROOT}/${KI_ID}"
mkdir -p "${KI_DIR}/artifacts"

# ── Stats & Metadata ───────────────────────────────────────────────────────────
UPDATED_AT=$(date -u +"%Y-%m-%dT%H:%M:%SZ")
LEARNING_COUNT=$(grep -c "\[" "${PROJECT_LOG_DIR}/learnings.log" 2>/dev/null || echo 0)
SUMMARY="Project-specific memory and learnings for ${WORKSPACE_ROOT}. Contains ${LEARNING_COUNT} distilled learnings and task history."

# ── Create/Update symlinks ────────────────────────────────────────────────────
# Link the logs into the artifacts directory
ln -sf "${PROJECT_LOG_DIR}/learnings.log" "${KI_DIR}/artifacts/learnings.log"
ln -sf "${PROJECT_LOG_DIR}/timeline.log" "${KI_DIR}/artifacts/timeline.log"

# ── Write metadata.json ───────────────────────────────────────────────────────
cat > "${KI_DIR}/metadata.json" <<EOF
{
  "title": "Project Memory: ${PATH_SLUG}",
  "summary": "${SUMMARY}",
  "created_at": "${UPDATED_AT}",
  "updated_at": "${UPDATED_AT}",
  "tags": ["project-memory", "${PATH_SLUG}"],
  "references": ["file://${WORKSPACE_ROOT}"],
  "learning_count": ${LEARNING_COUNT}
}
EOF

echo "[sync_project_ki] ✅ KI metadata updated for ${KI_ID}"
echo "[sync_project_ki]    Location : ${KI_DIR}"
echo "[sync_project_ki]    Learnings: ${LEARNING_COUNT}"
