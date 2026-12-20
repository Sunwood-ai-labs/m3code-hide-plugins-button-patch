#!/usr/bin/env bash
set -euo pipefail

if [ $# -lt 1 ]; then
  echo "Usage: $0 <m3code-repo-path> [--skip-build] [--revert]" >&2
  exit 1
fi

REPO_PATH="$1"
shift

SKIP_BUILD=0
REVERT=0
for arg in "$@"; do
  case "$arg" in
    --skip-build) SKIP_BUILD=1 ;;
    --revert) REVERT=1 ;;
    *)
      echo "Unknown option: $arg" >&2
      exit 1
      ;;
  esac
done

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
PATCH_FILE="$SCRIPT_DIR/patches/hide-plugins-button.patch"

if [ ! -f "$REPO_PATH/apps/web/src/components/M3PluginSlotHost.tsx" ]; then
  echo "Target file not found: $REPO_PATH/apps/web/src/components/M3PluginSlotHost.tsx" >&2
  exit 1
fi

if [ "$REVERT" -eq 1 ]; then
  git -C "$REPO_PATH" apply --reverse --check "$PATCH_FILE"
  git -C "$REPO_PATH" apply --reverse "$PATCH_FILE"
  echo "Reverted patch in $REPO_PATH"
else
  if git -C "$REPO_PATH" apply --check "$PATCH_FILE" 2>/dev/null; then
    git -C "$REPO_PATH" apply "$PATCH_FILE"
    echo "Applied patch to $REPO_PATH"
  elif git -C "$REPO_PATH" apply --reverse --check "$PATCH_FILE" 2>/dev/null; then
    echo "Patch is already applied in $REPO_PATH"
  else
    echo "Patch does not apply cleanly to $REPO_PATH" >&2
    exit 1
  fi
fi

if [ "$SKIP_BUILD" -eq 1 ]; then
  echo "Skipped web build (--skip-build)."
  exit 0
fi

VP_BIN="$REPO_PATH/apps/web/node_modules/.bin/vp"
if [ ! -x "$VP_BIN" ]; then
  VP_BIN="$REPO_PATH/node_modules/.bin/vp"
fi
if [ ! -x "$VP_BIN" ]; then
  echo "vp binary not found. Run with --skip-build and build manually." >&2
  exit 1
fi

(cd "$REPO_PATH/apps/web" && "$VP_BIN" build)

if [ -d "$REPO_PATH/apps/web/dist" ] && [ -d "$REPO_PATH/apps/server/dist/client" ]; then
  cp -R "$REPO_PATH/apps/web/dist/." "$REPO_PATH/apps/server/dist/client/"
  echo "Synced apps/web/dist -> apps/server/dist/client. Reload M3 Code to apply."
fi
