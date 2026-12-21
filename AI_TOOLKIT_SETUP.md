# Reusable AI Toolkit Setup

## What this adds
- `AGENTS.md`: shared instructions for coding agents.
- `scripts/setup-ai-toolkit.sh`: installs the shared command-line tools and agent integrations in the Codespace user's home directory.
- `.repomixignore`: excludes common credentials, local configuration, build output, APKs, and generated dumps from repository context bundles.

## Included tools
- **Everything Claude Code (ECC):** cloned as a reference toolkit. Its Claude-specific hooks, commands, and plugins are not automatically enabled in Antigravity or Gemini.
- **UI UX Pro Max:** installs its CLI and globally provisions its skill for Antigravity and Gemini when those CLIs are available.
- **Superpowers:** installs as an Antigravity plugin and a Gemini CLI extension when those CLIs are available.
- **Repomix:** installs its CLI for generating repository context bundles.

## Run in Codespaces
Open the repository root in the Codespaces terminal and run:

```bash
bash scripts/setup-ai-toolkit.sh
```

The script requires Node.js/npm and Git. It installs tools globally in the Codespace environment and stores upstream reference clones under `~/.local/share/websitebuilder-ai-toolkit/upstream`. It does not edit Android application source, Gradle configuration, or CI workflows.

After it completes, restart Antigravity/Gemini sessions so they reload their newly installed skills/extensions. Verify the tools with:

```bash
repomix --version
uipro --help
agy --version
gemini --version
```

If a CLI is not installed, the script reports that its agent-specific integration was skipped. Install that CLI and rerun the script.

## Reuse in other repositories
The global tools and skills are available in the same Codespace user environment, subject to the environment's persistence. Copy the small `AGENTS.md` collaboration contract into another project only after adapting its project-specific instructions. Run Repomix from the target repository and review its output before sharing.

## Safety and compatibility
- Review upstream READMEs, licenses, scripts, and permissions before enabling additional hooks or extensions.
- Do not copy entire upstream repositories into the Android app repository.
- Never include `.env`, signing keys, credentials, `local.properties`, customer data, or generated APKs in Repomix output.
- This repository is public; treat every committed file as publicly readable.
- Keep upstream updates deliberate and inspect diffs before adopting them.
- A successful installer run does not prove that an agent extension loaded; restart the agent and verify its skill/extension list.
