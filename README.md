# AI Brain (Obsidian Vault)

Single Source of Truth for persistent AI context, rules, project memory, knowledge, and reusable skills shared across **Antigravity**, **Claude Code**, and **Codex**.

## Structure
- `00-core/` — Always-on rules (`GLOBAL-RULES.md`) and vault index (`MEMORY-INDEX.md`). Keep concise.
- `01-profile/` — Personal profile, working preferences, and local environment notes.
- `02-projects/` — Per-project architecture, decisions, and preferences.
- `03-knowledge/` — On-demand debugging notes, patterns, and tool references.
- `04-skills/` — Cross-harness reusable skills (`<skill-name>/SKILL.md`).
- `05-journal/` — Session logs (not auto-loaded).
- `scripts/setup-links.ps1` — Idempotent script to wire symlinks/junctions into Antigravity, Claude Code, and Codex.

## Setup on a New Windows Machine
1. Clone this private repository (for example into `C:\Users\nassb\Documents\ai-brain`).
2. Run in PowerShell:
   ```powershell
   powershell -ExecutionPolicy Bypass -File .\scripts\setup-links.ps1
   ```
3. Open the folder in Obsidian as a Vault.
