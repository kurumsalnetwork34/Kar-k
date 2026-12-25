#!/usr/bin/env bash
# Depoda tutulmayan parçaları indirir. Yeni bir ortamda bir kez çalıştırın: bash kur.sh
#   1) Scrolltide'ın 12 hazır sitesi: lisansı yeniden dağıtıma izin vermediği için kaynağından alınır.
#   2) Visualize'ın npm paketleri.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS="$ROOT/.claude/skills"
SCROLLTIDE_COMMIT="c8c10b236cb6be5ad3bb30e31b51bfe521ad23a8"

echo "1/2 Scrolltide siteleri"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
git init -q "$TMP"
git -C "$TMP" fetch -q --depth 1 https://github.com/scrolltide/ai-studio-skill "$SCROLLTIDE_COMMIT"
git -C "$TMP" checkout -q FETCH_HEAD -- skills/scrolltide-ai-studio/library
cp "$TMP"/skills/scrolltide-ai-studio/library/*.md "$SKILLS/scrolltide-ai-studio/library/"

echo "2/2 Visualize paketleri"
cd "$SKILLS/visualize"
if command -v pnpm >/dev/null; then
  pnpm install --frozen-lockfile --ignore-scripts
else
  npm install --ignore-scripts --no-package-lock --no-audit --no-fund
fi
echo "Tamam."
