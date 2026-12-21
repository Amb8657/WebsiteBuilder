# AI Development Workflow

This document is the master operating guide for using ChatGPT, Gemini CLI, and the shared development resources on this project. It supplements (and does not replace) `AI_COORDINATION.md`, `GEMINI.md`, and `BUILD_PROGRESS.md`.

## 1. Source of truth

- GitHub is the canonical source of truth for project files and decisions.
- Check the current default branch and latest commit before planning or editing.
- Read `AI_COORDINATION.md`, `GEMINI.md`, and `BUILD_PROGRESS.md` before substantial work.
- Never treat an old chat, generated summary, local copy, or packaged codebase as newer than GitHub.
- Keep changes small, reviewable, and committed with descriptive messages.

## 2. Roles

### Project owner
- Makes product, scope, design, privacy, and release decisions.
- Tests the app on the actual Android phone and approves visual changes.
- Must approve destructive changes, dependency additions, paid services, and release publication.

### ChatGPT — planner and independent reviewer
- Clarifies requirements and converts them into acceptance criteria.
- Inspects repository state and relevant files before advising.
- Reviews Gemini's proposed plan and completed diff independently.
- Checks for regressions, missing tests, security risks, and mismatch with the approved UI.
- Maintains durable project notes only through reviewed GitHub changes.
- Must not claim it ran a build, emulator, or device test unless an execution result proves it.

### Gemini CLI — primary implementation agent
- Implements approved tasks in the repository.
- Uses the existing architecture and project conventions.
- Runs available checks/builds and reports exact commands and outcomes.
- Updates progress and handoff notes when appropriate.
- Does not silently change product requirements or mark unverified work complete.

### GitHub Actions / cloud runner
- Performs builds and automated tests when a configured workflow is triggered.
- Its logs and artifacts are evidence; a green workflow does not replace required physical-device testing.
- Do not assume an action ran until its run and result are visible.

## 3. Standard task cycle

1. **Inspect:** confirm branch/commit; read the three project guidance files; inspect relevant source, tests, and workflows.
2. **Specify:** write the user-visible behavior, constraints, acceptance criteria, and non-goals.
3. **Plan:** break work into small tasks with likely files and test strategy. Ask the owner only about decisions that materially affect the result.
4. **Implement:** Gemini makes focused changes. Avoid unrelated refactors.
5. **Verify:** run targeted tests, then the Android build and relevant regression checks. Record commands, results, and limitations.
6. **Review:** ChatGPT reviews the diff against the specification and looks for edge cases and regressions.
7. **Report:** summarize files changed, commit, checks run, evidence, remaining work, and any owner action needed.
8. **Update memory:** update `BUILD_PROGRESS.md` only when evidence supports a status change; update `AI_COORDINATION.md` for durable collaboration decisions.

## 4. Definition of done

A task is complete only when:
- The requested behavior is implemented, not merely represented by a UI control.
- Relevant tests/checks pass, or an explicit reason and remaining risk are documented.
- No known critical regression remains in the affected user flows.
- The project builds successfully when a build is applicable.
- Progress notes match observed evidence.
- The owner is told what still needs real-device testing or approval.

Never fabricate test output, screenshots, emulator results, APK artifacts, or completion status.

## 5. Android-phone-first operating model

The owner works from an Android phone; do not assume access to Windows, macOS, or a desktop PC.

- Prefer GitHub mobile/web UI for reviewing issues, commits, workflow runs, and artifacts.
- Use a browser-accessible cloud development environment or the existing GitHub Actions runner for terminal/build work when needed.
- A phone browser is the control surface; the build itself runs remotely.
- Do not assume GitHub mobile or the ChatGPT GitHub connection can run Gemini CLI or an interactive terminal.
- Before using a cloud environment, explain any usage limits, billing risks, storage persistence, and required sign-in. Never enable paid resources or incur charges without explicit approval.
- Termux may be considered for lightweight local tasks only after checking Android/device compatibility; do not make it a prerequisite.
- Keep instructions copy-paste friendly and provide one step at a time when owner interaction is required.

## 6. Shared tools and repository policy

These are reusable upstream resources, not code to copy wholesale into this app:

- **Everything Claude Code (ECC):** reusable agent roles, rules, skills, hooks, and workflows. Adopt only components that are compatible with the active agent and project.
- **UI UX Pro Max:** design-system guidance, styles, palettes, typography, and UX patterns. Use it to inform design decisions; do not let it override the approved product design.
- **Superpowers:** structured brainstorming, planning, test-driven implementation, debugging, and review workflows. Gemini CLI has an upstream extension installation path; install only in a controlled development environment and verify the installed version.
- **Repomix:** optional tool to package repository context for review. Generated packs are snapshots, can become stale, and must never be treated as the source of truth.

Do not duplicate entire upstream repositories into this application repository. Prefer documented installation/configuration and pinned versions where practical. Check upstream licensing and current installation instructions before adoption. Avoid overlapping rules: this file defines project collaboration; `GEMINI.md` defines Gemini's project-specific coding instructions; upstream skills supply optional methods.

## 7. Safe handling

- Never commit API keys, access tokens, passwords, signing keys, private certificates, or personal data.
- Use GitHub Actions secrets for CI credentials and reference them by secret name only.
- Do not print secrets in logs or include them in Repomix/context bundles.
- Review dependency changes, scripts, hooks, and third-party instructions before execution.
- Do not run untrusted commands or install hooks/extensions without reviewing their source and permissions.
- Keep backups/commits before migrations or broad edits.
- The repository is currently marked public; treat every committed file and issue as publicly visible. Do not put private client data or confidential business information here.

## 8. Handoff format

Every substantial handoff must include:

- Repository and branch:
- Starting commit:
- Ending commit:
- Goal and acceptance criteria:
- Files changed:
- Implementation summary:
- Commands/tests run and exact results:
- Build/CI run link or artifact, if available:
- Known gaps/risks:
- Owner action required:
- Recommended next task:

## 9. Current project-specific instruction

For WebsiteBuilder, the product goal and priority list remain in `GEMINI.md`; the verified feature checklist and QA gates remain in `BUILD_PROGRESS.md`. This document does not change those requirements or mark any feature complete.
