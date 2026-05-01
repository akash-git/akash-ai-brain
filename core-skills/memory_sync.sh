#!/usr/bin/env bash
# ==============================================================================
# memory_sync.sh
# Purpose : Project-level agent memory syncing via git.
# ==============================================================================
set -euo pipefail

# ── Configuration ──────────────────────────────────────────────────────────────
readonly CONFIG_FILE="/apps/Akash-brain/config/memory.json"
if [[ ! -f "$CONFIG_FILE" ]]; then
    echo "[memory_sync] ERROR: Config file not found at $CONFIG_FILE" >&2
    exit 1
fi

BRAINS_ROOT=$(jq -r '.project_brains_root' "$CONFIG_FILE")
GLOBAL_BRAIN_ROOT=$(jq -r '.global_brain_root' "$CONFIG_FILE")

# ── Path Resolution ────────────────────────────────────────────────────────────
WORKSPACE_ROOT=$(git rev-parse --show-toplevel 2>/dev/null || pwd)

if [[ "$WORKSPACE_ROOT" == "$GLOBAL_BRAIN_ROOT" ]]; then
    LOG_DIR="${GLOBAL_BRAIN_ROOT}/logs"
else
    # Create a unique slug from the absolute path to avoid collisions
    # e.g. /apps/games -> apps-games
    PATH_SLUG=$(echo "$WORKSPACE_ROOT" | sed 's|^/||' | sed 's|/|-|g')
    LOG_DIR="${BRAINS_ROOT}/${PATH_SLUG}/logs"
fi

mkdir -p "$LOG_DIR"

LEARNINGS_LOG="${LOG_DIR}/learnings.log"
TIMELINE_LOG="${LOG_DIR}/timeline.log"

function record_learning() {
    local entry="$1"
    local timestamp
    timestamp=$(date -u +"%Y-%m-%dT%H:%M:%SZ")
    echo "[$timestamp] $entry" >> "$LEARNINGS_LOG"
    echo "[memory_sync] Recorded learning in $LOG_DIR"
}

function record_timeline() {
    local task_id="$1"
    local status="$2"
    local timestamp
    timestamp=$(date -u +"%Y-%m-%dT%H:%M:%SZ")
    echo "[$timestamp] Task: $task_id | Status: $status" >> "$TIMELINE_LOG"
    echo "[memory_sync] Updated timeline in $LOG_DIR"
}

function sync_brain() {
    echo "🔄 Syncing Brain logs for workspace: $WORKSPACE_ROOT"
    
    # If the logs are outside the workspace (which they are for non-global projects),
    # we might need a different sync strategy. 
    # But wait, if they are in ~/.gemini/antigravity/project-memories, 
    # maybe we should just keep them local or have a global sync repo?
    
    # For now, let's stick to the current behavior if they are inside a git repo.
    if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
        # If the logs are in the workspace, we can use git.
        # But if they are in BRAINS_ROOT, they are NOT in the workspace.
        
        if [[ "$WORKSPACE_ROOT" == "$GLOBAL_BRAIN_ROOT" ]]; then
            git add "$LOG_DIR"
            git commit -m "brain-sync: updating global learnings and timeline" || echo "Nothing to sync."
            git push origin main || echo "Remote sync failed, staying local."
        else
            echo "[memory_sync] Note: Project logs are stored centrally at $LOG_DIR"
            echo "[memory_sync] To sync these logs, use 'sync_project_ki.sh'"
        fi
    else
        echo "[memory_sync] Not a git repository. Logs kept locally at $LOG_DIR"
    fi
}

# ── Main ──────────────────────────────────────────────────────────────────────

case "${1:-help}" in
    learn) record_learning "${2:-}" ;;
    time)  record_timeline "${2:-}" "${3:-}" ;;
    sync)  sync_brain ;;
    *)     echo "Usage: $0 {learn|time|sync}" ;;
esac
