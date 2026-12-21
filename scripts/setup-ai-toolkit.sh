#!/usr/bin/env bash
set -euo pipefail

# Installs reusable agent tooling in the Codespace user's home, not the app source.
TOOL_HOME="${HOME}/.local/share/websitebuilder-ai-toolkit"
mkdir -p "$TOOL_HOME/upstream"

clone_or_update() {
  local url="$1" dir="$2"
  if [ -d "$dir/.git" ]; then
    git -C "$dir" fetch --depth=1 origin
    git -C "$dir" reset --hard FETCH_HEAD
  else
    git clone --depth=1 "$url" "$dir"
  fi
}

echo "1/4 — Fetching upstream reference repositories..."
clone_or_update https://github.com/affaan-m/everything-claude-code.git "$TOOL_HOME/upstream/everything-claude-code"
clone_or_update https://github.com/nextlevelbuilder/ui-ux-pro-max-skill.git "$TOOL_HOME/upstream/ui-ux-pro-max-skill"
clone_or_update https://github.com/obra/superpowers.git "$TOOL_HOME/upstream/superpowers"

if ! command -v npm >/dev/null 2>&1; then
  echo "npm is required for Repomix and UI UX Pro Max CLI. Install Node.js/npm, then rerun."
  exit 1
fi

echo "2/4 — Installing command-line tools..."
command -v repomix >/dev/null 2>&1 || npm install --global repomix
command -v uipro >/dev/null 2>&1 || npm install --global ui-ux-pro-max-cli

echo "3/4 — Installing UI UX Pro Max globally for available coding agents..."
if command -v agy >/dev/null 2>&1; then
  uipro init --ai antigravity --global
else
  echo "Antigravity CLI (agy) not found; skipped its UI UX Pro Max integration."
fi
if command -v gemini >/dev/null 2>&1; then
  uipro init --ai gemini --global
else
  echo "Gemini CLI not found; skipped its UI UX Pro Max integration."
fi

echo "4/4 — Installing Superpowers for available coding agents..."
if command -v agy >/dev/null 2>&1; then
  agy plugin install https://github.com/obra/superpowers
else
  echo "Antigravity CLI (agy) not found; skipped Superpowers for Antigravity."
fi
if command -v gemini >/dev/null 2>&1; then
  gemini extensions install https://github.com/obra/superpowers
else
  echo "Gemini CLI not found; skipped Superpowers for Gemini."
fi

echo
echo "Setup commands completed. Verify with: repomix --version; uipro --help; agy --version; gemini --version"
echo "Upstream reference clones: $TOOL_HOME/upstream"
echo "ECC is included as a reviewed reference clone; its Claude-specific hooks/plugins are NOT auto-enabled."
echo "Restart agent sessions so they reload newly installed skills/extensions."
