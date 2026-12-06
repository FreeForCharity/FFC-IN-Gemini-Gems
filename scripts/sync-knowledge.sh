#!/usr/bin/env bash
# Refresh gem/knowledge/ from FFC-IN-Claude-Plugins (the source of truth).
# Usage: scripts/sync-knowledge.sh [--check]   --check exits 1 if the copy has drifted.
set -euo pipefail
cd "$(dirname "$0")/.."
SRC_REPO="https://github.com/FreeForCharity/FFC-IN-Claude-Plugins"
SRC_PATH="plugins/ffc-site-owner/skills/ffc-getting-started/references"
FILES=(prerequisites-checklist.md application-materials.md guides.md site-owner-setup.md)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
git clone -q --depth 1 "$SRC_REPO" "$tmp/src"
drift=0
for f in "${FILES[@]}"; do
  if [[ "${1:-}" == "--check" ]]; then
    if ! cmp -s "$tmp/src/$SRC_PATH/$f" "gem/knowledge/$f"; then
      echo "::error file=gem/knowledge/$f::out of date with FFC-IN-Claude-Plugins; run scripts/sync-knowledge.sh"
      drift=1
    fi
  else
    cp "$tmp/src/$SRC_PATH/$f" "gem/knowledge/$f"
  fi
done
if [[ "${1:-}" == "--check" ]]; then
  [[ $drift -eq 0 ]] && echo "gem/knowledge matches FFC-IN-Claude-Plugins (${#FILES[@]} files)"
  exit $drift
fi
echo "Synced ${#FILES[@]} files into gem/knowledge/"
