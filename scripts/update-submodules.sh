#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

clone_if_missing() {
  local path="$1" url="$2"
  if [ ! -d "$path/.git" ]; then
    rm -rf "$path"
    git clone "$url" "$path"
  fi
}

clone_if_missing content git@github.com:inxeoz/source-docs.git
clone_if_missing themes/spaceboy git@github.com:inxeoz/spaceboy.git

git -C content fetch origin
git -C content checkout "$(git -C content rev-parse origin/HEAD 2>/dev/null || echo origin/main)"
CONTENT_SHA="$(git -C content rev-parse HEAD)"
git add content

git -C themes/spaceboy fetch origin
git -C themes/spaceboy checkout "$(git -C themes/spaceboy rev-parse origin/HEAD 2>/dev/null || echo origin/main)"
SPACEBOY_SHA="$(git -C themes/spaceboy rev-parse HEAD)"
git add themes/spaceboy

echo "content:      $CONTENT_SHA"
echo "spaceboy:     $SPACEBOY_SHA"
echo "Now commit with: git commit -m 'bump submodules to latest'"
