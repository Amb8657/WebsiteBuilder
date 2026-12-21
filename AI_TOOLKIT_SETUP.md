# Reusable AI Toolkit Setup

## What this branch adds
- `AGENTS.md`: common entry point for Antigravity, Gemini, and other coding agents.
- `scripts/setup-ai-toolkit.sh`: clones reusable upstream references outside the app source and installs Repomix if npm is available.
- `.repomixignore`: excludes common credentials, local configuration, build output, and generated artifacts from Repomix bundles.

## Included upstream references
- Everything Claude Code (ECC): reusable agent roles, skills, rules, and hooks. Its native components are not automatically compatible with every agent; review and adapt selectively.
- UI UX Pro Max: design-system and UI/UX guidance. It must not override the approved WebsiteBuilder design.
- Superpowers: structured brainstorming, planning, debugging, and testing workflows. Check current compatibility and upstream install instructions for the agent you use.
- Repomix: creates repository context bundles. Bundles are snapshots, can become stale, and must be checked for secrets before sharing.

## Install in Codespaces
From the repository root:
```bash
bash scripts/setup-ai-toolkit.sh
```

The script stores upstream clones under `~/.local/share/websitebuilder-ai-toolkit/upstream`, outside the app source tree. It does not modify Java files, Android resources, Gradle files, or CI workflows. It does not automatically execute third-party hooks or extension installers.

## Agent entry point
All agents should read `AGENTS.md`, then `AI_COORDINATION.md`, `GEMINI.md`, `BUILD_PROGRESS.md`, and `AI_WORKFLOW.md`.

## Safety
- Review upstream READMEs, license, scripts, and permissions before enabling extensions/hooks.
- Do not copy entire upstream repositories into this application repository.
- Never include `.env`, signing keys, credentials, `local.properties`, customer data, or generated APKs in Repomix output.
- Treat committed files as publicly readable; the repository visibility must be checked before adding sensitive material.
- Keep upstream updates deliberate and inspect diffs before adopting changes.
