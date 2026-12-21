# Shared AI Agent Instructions — WebsiteBuilder

This file is the cross-agent entry point for Antigravity, Gemini, and other coding agents.
Read these files before substantial work, in this order:
1. `AI_COORDINATION.md` — collaboration and handoff contract.
2. `GEMINI.md` — product goals, current priorities, and engineering constraints.
3. `BUILD_PROGRESS.md` — evidence-based implementation checklist.
4. `AI_WORKFLOW.md` — task cycle, tool policy, security, and handoff format.

## Operating rules
- GitHub is the source of truth. Confirm branch and latest commit before editing.
- Preserve the approved product requirements and existing architecture.
- Never claim a build, test, emulator run, or device check passed unless you observed its result.
- Implement real behavior; do not add dead controls or mock functionality.
- Make focused changes, run the narrowest useful tests plus Android build, and report exact results.
- Update progress only when evidence supports a checklist change.
- Never commit credentials, API keys, signing material, private customer data, or generated repository dumps.
- Ask the owner before destructive changes, paid services, publishing, or changing product scope.

## Required task report
Repository/branch; starting and ending commit; objective; files changed; implementation; commands and exact results; build/CI evidence; remaining risks; owner action; next task.
