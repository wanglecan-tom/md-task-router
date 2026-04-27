#!/usr/bin/env bash
#
# quick-install.sh
# One-command setup for md-task-router.
#
# Usage:
#   bash bin/quick-install.sh [WORKSPACE_ROOT]
#
# Behavior:
#   - Uses first argument as WORKSPACE_ROOT, else existing env var,
#     else defaults to ~/notes.
#   - Creates task-board.md from sample if missing.
#   - Installs task-check skill into ~/.claude/skills/task-check.
#   - On macOS, checks fswatch and calls bin/install.sh.
#   - On Linux, performs setup and prints next-step portability guidance.

set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TARGET_WORKSPACE="${1:-${WORKSPACE_ROOT:-$HOME/notes}}"

log() {
  echo "[md-task-router] $*"
}

fail() {
  echo "[md-task-router] ERROR: $*" >&2
  exit 1
}

ensure_cmd() {
  local cmd="$1"
  local hint="$2"
  if ! command -v "$cmd" >/dev/null 2>&1; then
    fail "Missing '$cmd'. $hint"
  fi
}

log "Repo root: $REPO_ROOT"
log "Workspace: $TARGET_WORKSPACE"

mkdir -p "$TARGET_WORKSPACE"

if [ ! -f "$TARGET_WORKSPACE/task-board.md" ]; then
  cp "$REPO_ROOT/sample/task-board.md" "$TARGET_WORKSPACE/task-board.md"
  log "Created $TARGET_WORKSPACE/task-board.md from sample template"
else
  log "Found existing $TARGET_WORKSPACE/task-board.md"
fi

SKILL_DIR="$HOME/.claude/skills/task-check"
mkdir -p "$SKILL_DIR"
cp "$REPO_ROOT/skill/SKILL.md" "$SKILL_DIR/SKILL.md"
log "Installed skill to $SKILL_DIR/SKILL.md"

OS_NAME="$(uname -s)"
case "$OS_NAME" in
  Darwin)
    ensure_cmd launchctl "launchctl is required on macOS."
    if ! command -v fswatch >/dev/null 2>&1; then
      fail "Missing 'fswatch'. Install with: brew install fswatch"
    fi

    export WORKSPACE_ROOT="$TARGET_WORKSPACE"
    bash "$REPO_ROOT/bin/install.sh"

    log "Done. Check status with: bash $REPO_ROOT/bin/status.sh"
    ;;
  Linux)
    log "Linux detected. Base setup is complete, but launchd install is macOS-only."
    log "Next step: port watcher/service per README 'Portability (Linux)' section."
    log "Tip: install inotify-tools and adapt watcher + service units."
    ;;
  *)
    fail "Unsupported OS: $OS_NAME"
    ;;
esac
