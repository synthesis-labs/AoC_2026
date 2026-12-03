#!/usr/bin/env bash
# Sync AoC2026/ into synthesis-labs/AoC_2026 under liad/.
#   AoC2026/<path> -> AoC_2026/liad/<path>
# Usage: ./sync.sh ["commit message"]   (prompts if no message given)
set -euo pipefail

REMOTE="git@github.com:synthesis-labs/AoC_2026.git"
SRC_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CLONE_DIR="$SRC_DIR/.sync/AoC_2026"
DEST="$CLONE_DIR/liad"

# Clone or refresh the target repo.
if [[ -d "$CLONE_DIR/.git" ]]; then
  git -C "$CLONE_DIR" fetch origin
  git -C "$CLONE_DIR" reset --hard "origin/HEAD"
else
  mkdir -p "$(dirname "$CLONE_DIR")"
  git clone "$REMOTE" "$CLONE_DIR"
fi

# Replace liad/ with the current contents of AoC2026/ (tracked + untracked, minus gitignored).
rm -rf "$DEST"
mkdir -p "$DEST"
cd "$SRC_DIR"
git ls-files -z --cached --others --exclude-standard . | while IFS= read -r -d '' f; do
  [[ -e "$f" ]] || continue # deleted locally but not yet committed
  mkdir -p "$DEST/$(dirname "$f")"
  cp -p "$f" "$DEST/$f"
done

cd "$CLONE_DIR"
git add -A liad
if git diff --cached --quiet; then
  echo "Nothing to sync."
  exit 0
fi
git status --short

MSG="${1:-}"
if [[ -z "$MSG" ]]; then
  read -r -p "Commit message: " MSG
fi
[[ -n "$MSG" ]] || { echo "Empty commit message, aborting." >&2; exit 1; }

git commit -m "$MSG"
git push origin HEAD
