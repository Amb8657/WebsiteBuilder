#!/usr/bin/env bash
set -euo pipefail

# Installs reusable tools outside the application source tree.
# Run manually from the repository root; this script does not edit app code.
ROOT="$(git rev-parse --show-toplevel 2>/dev/null || pwd)"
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

echo "Installing/updating reference repositories outside the app source..."
clone_or_update https://github.com/affaan-m/everything-claude-code.git "$TOOL_HOME/upstream/everything-claude-code"
clone_or_update https://github.com/nextlevelbuilder/ui-ux-pro-max-skill.git "$TOOL_HOME/upstream/ui-ux-pro-max-skill"
clone_or_update https://github.com/obra/superpowers.git "$TOOL_HOME/upstream/superpowers"

if command -v npm >/dev/null 2>&1; then
  if ! command -v repomix >/dev/null 2>&1; then
    npm install --global repomix
  else
    echo "Repomix already installed: $(repomix --version 2>/dev/null || true)"
  fi
else
  echo "npm not found; skipped Repomix installation."
fi

echo
echo "Reference repositories are in: $TOOL_HOME/upstream"
echo "Review each upstream README and install only the agent-specific components you intend to use."
echo "No upstream hooks, extensions, or agent instructions were executed or copied into the app."
echo "Project root: $ROOT"
